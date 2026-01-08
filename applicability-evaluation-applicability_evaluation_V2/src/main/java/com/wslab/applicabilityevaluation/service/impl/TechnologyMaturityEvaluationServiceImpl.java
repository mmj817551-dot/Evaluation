package com.wslab.applicabilityevaluation.service.impl;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.service.TechnologyMaturityEvaluationService;
import org.springframework.stereotype.Service;
import java.util.HashMap;
import java.util.Map;

/**
 * 技术成熟度评估实现类
 *
 * 计算公式：
 *   f_maturity = 100 × (0.7 × TRL_norm + 0.3 × Regulation_norm)
 *
 * 其中：
 *   - TRL_norm ：来自 Powerunit 表的 "成熟度" 字段（范围 0~1）
 *   - Regulation_norm ：由燃料类型 和 适用水域 修正得到
 *
 * 结果输出范围：0 ~ 100，值越高表示技术越成熟、法规越完善。
 */
@Service
public class TechnologyMaturityEvaluationServiceImpl implements TechnologyMaturityEvaluationService {
    private static final double W_TRL = 0.7;
    private static final double W_REG = 0.3;

    /**
     * 燃料类型对应的法规成熟度基础值（FuelRegBase）
     * 代表该燃料在国际标准、船级社规则、产业配套等方面的成熟程度。
     * 范围：0~1，越高越成熟。
     */
    private static final Map<String, Double> FUEL_REG_BASE = new HashMap<>();
    static {
        // === 复合燃料：取组成项的最小值 ===
        // 组成值：柴油=0.99, LNG=0.95, 动力电池(电力)=0.93, 氨=0.55
        FUEL_REG_BASE.put("LNG和柴油",         0.95); // min(0.95, 0.99)
        FUEL_REG_BASE.put("氨和柴油",           0.55); // min(0.55, 0.99)
        FUEL_REG_BASE.put("柴油和LNG和电力",     0.93); // min(0.99, 0.95, 0.93)

        // === 单一燃料/介质 ===
        FUEL_REG_BASE.put("柴油",       0.99);
        FUEL_REG_BASE.put("LNG",        0.95);
        FUEL_REG_BASE.put("甲醇",       0.88);
        FUEL_REG_BASE.put("生物甲醇",   0.88);
        FUEL_REG_BASE.put("生物柴油",   0.92);
        FUEL_REG_BASE.put("氢气",       0.65);
        FUEL_REG_BASE.put("氨",         0.55);

        // === 电池化学体系（视作“电力”类） ===
        FUEL_REG_BASE.put("磷酸铁锂电池", 0.95);
        FUEL_REG_BASE.put("三元锂电池",   0.90);
        FUEL_REG_BASE.put("锰酸锂电池",   0.88);
        FUEL_REG_BASE.put("钛酸锂电池",   0.93);
    }

    /**
     * 水域修正规则（AreaFactor）
     * 越复杂、越远的航区，对技术与法规要求越高 → 系数略低。
     */
    private static final Map<String, Double> AREA_FACTOR = new HashMap<>() {{
        put("内河", 1.00); // 内河航行环境相对稳定
        put("沿海", 0.92); // 沿海有更严格安全要求
        put("远洋", 0.88); // 远洋需国际认证，技术要求更高
    }};
    @Override
    public double calculateTechnologyMaturity(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew,
                                            GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft) {
        return 100.0;
    }

//    @Override
//    public double calculateTechnologyMaturity(Powerunit powerUnit) {
//        return 100.0;
//    }

    @Override
    public double calculateTechnologyMaturity(Powerunit powerUnit) {
        if (powerUnit == null) return 0.0;

        // 1) TRL：0~1 直接使用并做边界夹紧
        double trlNorm = clamp01(powerUnit.getMaturity());

        // 2) Regulation：仅用“燃料类型”参与（精确匹配；未命中则拆分后取最小），并乘以“水域修正”
        String fuelTypeExact = safeTrim(powerUnit.getFuelType());          // 不做 toLowerCase，保持与表一致
        double fuelRegBase   = calcFuelRegulationExactOrMinSplit(fuelTypeExact);
        double areaFactor    = calcAreaFactorExact(safeTrim(powerUnit.getApplicableWaterArea()));
        double regulationNorm = clamp01(fuelRegBase * areaFactor);

        // 3) 综合评分（0~100）
        double score01 = W_TRL * trlNorm + W_REG * regulationNorm;
        return clamp01(score01) * 100.0;
    }

/*    *
     * 法规成熟度：
     * 1) 先用 FUEL_REG_BASE 做“精确匹配”；
     * 2) 若未命中：按连接词拆分（和/与/及/、/逗号/分号/斜杠/连字符/空白），对每个子项去 FUEL_REG_BASE 查分，
     *    按规则“复合燃料取最小值”；
     * 3) 拆分后若存在任一子项未配置，整体返回兜底 0.85（提示需要完善 FUEL_REG_BASE）。
     * */

    private double calcFuelRegulationExactOrMinSplit(String fuelType) {
        if (fuelType == null || fuelType.isEmpty()) return 0.85;

        // 2.1 精确匹配
        Double exact = FUEL_REG_BASE.get(fuelType.trim());
        if (exact != null) return exact;

        // 2.2 未命中则拆分并取最小
        String[] parts = fuelType.split("[,，;；/\\\\\\-\\s]+|和|与|及|、");
        if (parts.length <= 1) return 0.85; // 单值但未配置 → 兜底

        double min = Double.POSITIVE_INFINITY;
        for (String raw : parts) {
            String token = safeTrim(raw);
            if (token.isEmpty()) continue;
            Double val = FUEL_REG_BASE.get(token);
            if (val == null) {
                // 任一子项缺失 → 返回兜底，便于你发现并补齐映射表
                return 0.85;
            }
            min = Math.min(min, val);
        }
        return clamp01(min == Double.POSITIVE_INFINITY ? 0.85 : min);
    }

/*    * 水域修正：优先精确匹配；若未命中，再做包含匹配做轻量容错（如“远洋航区”也能命中“远洋”）*/
    private double calcAreaFactorExact(String area) {
        if (area == null || area.isEmpty()) return 0.90;

        Double v = AREA_FACTOR.get(area.trim());
        if (v != null) return v;

        for (Map.Entry<String, Double> e : AREA_FACTOR.entrySet()) {
            if (area.contains(e.getKey())) {
                return e.getValue();
            }
        }
        return 0.90;
    }

/*    * 安全去空白（不改变大小写，以保证与 FUEL_REG_BASE 的键完全一致）*/
    private static String safeTrim(String s) {
        return s == null ? "" : s.trim();
    }

/*    * 夹紧到 [0,1]*/
    private static double clamp01(double v) {
        if (Double.isNaN(v) || Double.isInfinite(v)) return 0.0;
        return Math.max(0.0, Math.min(1.0, v));
    }
}