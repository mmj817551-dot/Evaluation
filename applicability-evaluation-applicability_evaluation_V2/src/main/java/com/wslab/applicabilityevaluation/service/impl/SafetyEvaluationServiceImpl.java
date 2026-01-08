package com.wslab.applicabilityevaluation.service.impl;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.service.SafetyEvaluationService;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
/**
 * 安全性评估实现类
 *
 * 计算公式：
 *   Safety = 100 × ( w_fuel × FuelSafety  +  w_sys × SystemSafety )
 *
 * 约定（与现有数据字段对齐）：
 *   1) FuelSafety：依据“燃料类型”给定安全基线（0~1），复合燃料按“最不安全原则”取子项最小值；
 *   2) SystemSafety：基于 MTBF(平均无故障时间/故障率字段)、大修期、主机冗余 归一化加权，再乘以航区与双燃料复杂度修正；
 *      - MTBF 使用 powerUnit.getFailureRate()（你的表中为 “平均无故障时间”）；
 *      - 大修期 使用 powerUnit.getOverhaulPeriod()（小时）；
 *      - 主机数量 使用 powerUnit.getNumEngines()（如“单主机/双主机/3”等），做冗余加分；
 *      - 航区 使用 powerUnit.getApplicableWaterArea()（内河/沿海/远洋）；
 *      - 双燃料复杂度 使用 powerUnit.getFuelQuantity()（如“单燃料/双燃料”）。
 */
@Service
public class SafetyEvaluationServiceImpl implements SafetyEvaluationService {
    // === 顶层权重（可按需微调） ===
    private static final double W_FUEL = 0.55;   // 燃料本征安全性权重
    private static final double W_SYS  = 0.45;   // 系统运行安全性权重

    // === SystemSafety 内部权重 ===
    private static final double W_MTBF      = 0.60; // 可靠性主导
    private static final double W_OVERHAUL  = 0.20; // 维护间隔
    private static final double W_REDUNDANCY= 0.20; // 冗余

    // === 归一化参考区间（工程合理范围，便于压缩到 [0,1]） ===
    private static final double MTBF_MIN_H  = 2_000;   // 低可靠边界（小时）
    private static final double MTBF_MAX_H  = 20_000;  // 高可靠边界（小时）
    private static final double OH_MIN_H    = 3_000;   // 大修期下界（小时）
    private static final double OH_MAX_H    = 24_000;  // 大修期上界（小时）

    // === 航区修正（更严苛环境 → 系数略低） ===
    private static final Map<String, Double> AREA_FACTOR = new HashMap<>() {{
        put("内河", 1.00);
        put("沿海", 0.96);
        put("远洋", 0.92);
    }};

    // === 双燃料/多能源复杂度修正（更多接口/切换 → 稍降） ===
    private static final Map<String, Double> FUEL_QUANTITY_FACTOR = new HashMap<>() {{
        put("单燃料", 1.00);
        put("双燃料", 0.97);
        put("多燃料", 0.95);
    }};

    /**
     * 燃料类型 → 安全基线（0~1），值越高越安全
     * 备注：此处是“固有/本征安全性”视角（毒性、易燃性、热稳定性、低温/高压条件等综合）
     * 复合燃料在计算时按“最不安全原则”取最小值，无需在此全部枚举复合键
     */
    private static final Map<String, Double> FUEL_SAFETY_BASE = new HashMap<>();
    static {
        // 传统燃料
        FUEL_SAFETY_BASE.put("柴油", 0.90);
        // 气体燃料
        FUEL_SAFETY_BASE.put("LNG", 0.85);      // 低温/蒸发/爆炸极限
        FUEL_SAFETY_BASE.put("氢气", 0.60);     // 极低点火能&宽爆炸范围
        FUEL_SAFETY_BASE.put("氨", 0.50);       // 强毒性/腐蚀性/泄漏危害
        // 醇类/生物燃料
        FUEL_SAFETY_BASE.put("甲醇", 0.80);     // 可燃+毒性，水溶性强
        FUEL_SAFETY_BASE.put("生物甲醇", 0.80);
        FUEL_SAFETY_BASE.put("生物柴油", 0.88);
        // 电池化学体系（热安全）
        FUEL_SAFETY_BASE.put("磷酸铁锂电池", 0.92);
        FUEL_SAFETY_BASE.put("三元锂电池",   0.70);
        FUEL_SAFETY_BASE.put("锰酸锂电池",   0.75);
        FUEL_SAFETY_BASE.put("钛酸锂电池",   0.95);
        // 复合写法可选择性直配（若存在表里一字不差的值）
        FUEL_SAFETY_BASE.put("LNG和柴油",       Math.min(FUEL_SAFETY_BASE.get("LNG"), FUEL_SAFETY_BASE.get("柴油")));
        FUEL_SAFETY_BASE.put("氨和柴油",         Math.min(FUEL_SAFETY_BASE.get("氨"),  FUEL_SAFETY_BASE.get("柴油")));
        FUEL_SAFETY_BASE.put("柴油和LNG和电力",  Math.min(Math.min(FUEL_SAFETY_BASE.get("柴油"), FUEL_SAFETY_BASE.get("LNG")),
                0.90 /* 电力/通用电化学安全基线，可按需独立键 */));
    }
    @Override
    public double calculateSafety(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew,
                                  GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft) {
        return 100.0;
    }
//    @Override
//    public double calculateSafety(Powerunit powerUnit) {
//        return 100.0;
//    }

    @Override
    public double calculateSafety(Powerunit powerUnit) {
        if (powerUnit == null) return 0.0;

        // ===== 1) 燃料本征安全性（0~1） =========================================
        String fuelType = safeTrim(powerUnit.getFuelType());
        double fuelSafety = calcFuelSafetyMinSplit(fuelType); // 复合燃料按最不安全原则（取最小）

        // ===== 2) 系统运行安全性（0~1） =========================================
        // 2.1 MTBF（平均无故障时间）来自字段：failureRate（你表中是“平均无故障时间”）
        double mtbfHours = safePositive(powerUnit.getFailureRate());
        double mtbfScore = normalize(mtbfHours, MTBF_MIN_H, MTBF_MAX_H);

        // 2.2 大修期（小时）
        double overhaulH = safePositive(powerUnit.getOverhaulPeriod());
        double overhaulScore = normalize(overhaulH, OH_MIN_H, OH_MAX_H);

        // 2.3 主机冗余（从 numEngines 解析）
        int engines = parseEngines(powerUnit.getNumEngines());
        double redundancyScore = engines >= 3 ? 1.00 : (engines == 2 ? 0.90 : 0.80);

        // 2.4 航区修正
        String area = safeTrim(powerUnit.getApplicableWaterArea());
        double areaFactor = AREA_FACTOR.getOrDefault(area, areaContains(area));

        // 2.5 双燃料/多燃料复杂度修正（若字段为空则不降）
        String fuelQty = safeTrim(powerUnit.getFuelQuantity());
        double qtyFactor = FUEL_QUANTITY_FACTOR.getOrDefault(fuelQty, 1.00);

        // 2.6 组合：先线性加权，再乘修正
        double baseSystem = clamp01(W_MTBF * mtbfScore + W_OVERHAUL * overhaulScore + W_REDUNDANCY * redundancyScore);
        double systemSafety = clamp01(baseSystem * qtyFactor * areaFactor);

        // ===== 3) 顶层组合 =======================================================
        double safety01 = W_FUEL * fuelSafety + W_SYS * systemSafety;
        return clamp01(safety01) * 100.0;
    }


    /** 复合燃料拆分后，对每个子项从 FUEL_SAFETY_BASE 取值，按“最不安全原则”取最小；若任一子项缺失则返回保守兜底 0.6 */
    private double calcFuelSafetyMinSplit(String fuelType) {
        if (fuelType == null || fuelType.isEmpty()) return 0.6; // 兜底
        Double exact = FUEL_SAFETY_BASE.get(fuelType);
        if (exact != null) return exact;

        String[] parts = fuelType.split("[,，;；/\\\\\\-\\s]+|和|与|及|、");
        if (parts.length <= 1) {
            // 单值但未配置 → 兜底（请在 FUEL_SAFETY_BASE 中补齐该键）
            return 0.6;
        }
        double min = Double.POSITIVE_INFINITY;
        for (String raw : parts) {
            String token = safeTrim(raw);
            if (token.isEmpty()) continue;
            Double v = FUEL_SAFETY_BASE.get(token);
            if (v == null) return 0.6; // 任一子项无配置 → 兜底，提示完善映射
            min = Math.min(min, v);
        }
        return clamp01(min == Double.POSITIVE_INFINITY ? 0.6 : min);
    }

    /** 按“包含”做轻量容错（例如“远洋航区”→命中“远洋”） */
    private double areaContains(String area) {
        if (area == null || area.isEmpty()) return 1.0;
        for (Map.Entry<String, Double> e : AREA_FACTOR.entrySet()) {
            if (area.contains(e.getKey())) return e.getValue();
        }
        return 1.0;
    }

    /** 从 “单主机/双主机/3/2/1” 等解析主机数量 */
    private int parseEngines(String numEngines) {
        if (numEngines == null || numEngines.isEmpty()) return 1;
        String s = numEngines.trim();
        // 数字优先
        try {
            return Math.max(1, Integer.parseInt(s.replaceAll("[^0-9]", "")));
        } catch (NumberFormatException ignore) {}
        // 中文关键字
        if (s.contains("双")) return 2;
        if (s.contains("三")) return 3;
        if (s.contains("四")) return 4;
        if (s.contains("单")) return 1;
        return 1;
    }

    /** 线性归一化并夹紧到 [0,1] */
    private static double normalize(double v, double vMin, double vMax) {
        if (Double.isNaN(v) || v <= 0) return 0.0;
        if (v <= vMin) return 0.0;
        if (v >= vMax) return 1.0;
        return (v - vMin) / (vMax - vMin);
    }

    /** 非正数保护 */
    private static double safePositive(Number n) {
        if (n == null) return 0.0;
        double v = n.doubleValue();
        return v > 0 ? v : 0.0;
    }

    private static double clamp01(double v) {
        if (Double.isNaN(v) || Double.isInfinite(v)) return 0.0;
        return Math.max(0.0, Math.min(1.0, v));
    }

    private static String safeTrim(String s) {
        return s == null ? "" : s.trim();
   }
}