package com.wslab.applicabilityevaluation.service.impl;
import com.wslab.applicabilityevaluation.mapper.InlandRiverSegmentMapper;
import com.wslab.applicabilityevaluation.mapper.ParameterMapper;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.service.FuelAvailabilityEvaluationService;
import com.wslab.applicabilityevaluation.util.CalculationUtils;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import java.util.HashMap;
import java.util.Map;
/**
 * 默认的燃料可供性评估服务实现类，返回一个固定的燃料可供性值。
 */
@Service
@Slf4j
public class FuelAvailabilityEvaluationServiceImpl implements FuelAvailabilityEvaluationService {
    private final ParameterMapper parameterMapper;
    private final InlandRiverSegmentMapper inlandRiverSegmentMapper;

    public FuelAvailabilityEvaluationServiceImpl(ParameterMapper parameterMapper,
                                                 InlandRiverSegmentMapper inlandRiverSegmentMapper) {
        this.parameterMapper = parameterMapper;
        this.inlandRiverSegmentMapper = inlandRiverSegmentMapper;
    }


    // ======================== 静态默认参数========================
    // 1. 三维权重（w1产能，w2覆盖，w3风险(取1-风险)）
    private double w1() { return 0.4; } // 产能权重
    private double w2() { return 0.4; } // 覆盖度权重
    private double w3() { return 0.2; } // 风险权重（反向）

    // 2. 风险子项权重
    private double theta1() { return 0.4; } // 合规/毒性风险权重
    private double theta2() { return 0.4; } // 价格波动风险权重
    private double theta3() { return 0.2; } // 供应链脆弱性风险权重

    // 3. 关键阈值
    private double reserveRate() { return 0.1; } // 安全储备率（10%）
    private double minProdGate() { return 0.3; } // 产能最低门槛（低于则降级）
    private double minCoverGate() { return 0.3; } // 覆盖度最低门槛（低于则降级）

    // 4. 燃料续航时间配置（单位：小时/满电/满箱）
    private static final Map<String, Double> FUEL_HOURS_PER_TANK = new HashMap<>();
    static {
        // 常见燃料默认续航时间（可根据实际场景调整）
        FUEL_HOURS_PER_TANK.put("柴油", 72.0);
        FUEL_HOURS_PER_TANK.put("低硫油", 72.0);
        FUEL_HOURS_PER_TANK.put("LNG", 60.0);
        FUEL_HOURS_PER_TANK.put("甲醇", 50.0);
        FUEL_HOURS_PER_TANK.put("绿色甲醇", 50.0);
        FUEL_HOURS_PER_TANK.put("氨", 48.0);
        FUEL_HOURS_PER_TANK.put("氢", 36.0);
        FUEL_HOURS_PER_TANK.put("磷酸铁锂电池", 24.0);
        FUEL_HOURS_PER_TANK.put("三元锂电池", 22.0);
        FUEL_HOURS_PER_TANK.put("电力柴油混动", 60.0);
        // 其他未配置燃料默认续航24小时
    }

    // 5. 燃料年供应总量（单位：吨）
    private static final Map<String, Double> FUEL_ANNUAL_SUPPLY = new HashMap<>();
    static {
        FUEL_ANNUAL_SUPPLY.put("柴油", 100000000.0); // 柴油供应充足
        FUEL_ANNUAL_SUPPLY.put("低硫油", 80000000.0);
        FUEL_ANNUAL_SUPPLY.put("LNG", 50000000.0);
        FUEL_ANNUAL_SUPPLY.put("甲醇", 30000000.0);
        FUEL_ANNUAL_SUPPLY.put("绿色甲醇", 5000000.0); // 绿色甲醇供应较少
        FUEL_ANNUAL_SUPPLY.put("氨", 3000000.0);
        FUEL_ANNUAL_SUPPLY.put("氢", 1000000.0);
        FUEL_ANNUAL_SUPPLY.put("磷酸铁锂电池", 1000000.0); // 电池供应链供应能力
        // 其他未配置燃料默认供应1000万吨
    }

    // 6. 航段港口配置
    // key: 航段名称（如"九江-上海"），value: [沿途总港口数, 支持该燃料加注的港口数]
    private static final Map<String, int[]> SEGMENT_PORT_CONFIG = new HashMap<>();
    static {
        SEGMENT_PORT_CONFIG.put("九江-上海", new int[]{8, 6}); // 沿途8个港口，6个支持常规燃料
        SEGMENT_PORT_CONFIG.put("大连-天津", new int[]{4, 3});
        SEGMENT_PORT_CONFIG.put("南京-南通", new int[]{3, 3});
        SEGMENT_PORT_CONFIG.put("安庆-芜湖", new int[]{2, 2});
        // 其他未配置航段默认：总港口数2，可用港口数1
    }

    // 7. 燃料风险系数
    private static final Map<String, RiskCoefficient> FUEL_RISK_CONFIG = new HashMap<>();
    static {
        // 风险系数范围：0-1（0=无风险，1=极高风险）
        FUEL_RISK_CONFIG.put("柴油", new RiskCoefficient(0.1, 0.3, 0.2)); // 柴油合规风险低
        FUEL_RISK_CONFIG.put("低硫油", new RiskCoefficient(0.05, 0.35, 0.2));
        FUEL_RISK_CONFIG.put("LNG", new RiskCoefficient(0.15, 0.4, 0.3));
        FUEL_RISK_CONFIG.put("甲醇", new RiskCoefficient(0.2, 0.5, 0.35));
        FUEL_RISK_CONFIG.put("绿色甲醇", new RiskCoefficient(0.1, 0.6, 0.4)); // 价格波动大
        FUEL_RISK_CONFIG.put("氨", new RiskCoefficient(0.3, 0.5, 0.5)); // 合规（毒性）风险较高
        FUEL_RISK_CONFIG.put("氢", new RiskCoefficient(0.25, 0.7, 0.6)); // 供应链脆弱
        FUEL_RISK_CONFIG.put("磷酸铁锂电池", new RiskCoefficient(0.05, 0.4, 0.3)); // 合规风险低
        // 其他未配置燃料默认风险：(0.2, 0.5, 0.3)
    }

    // 风险系数封装类
    private static class RiskCoefficient {
        double regRisk; // 合规/毒性风险
        double volRisk; // 价格波动风险
        double fragRisk; // 供应链脆弱性风险

        public RiskCoefficient(double regRisk, double volRisk, double fragRisk) {
            this.regRisk = regRisk;
            this.volRisk = volRisk;
            this.fragRisk = fragRisk;
        }
    }


    @Override
    public double calculateFuelAvailability(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew,
                                            GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft)  {
        return 100.0;
    }
    @Override
    public double calculateFuelAvailability(Powerunit powerUnit) {
        // 参数校验
        if (powerUnit == null) {
            throw new IllegalArgumentException("动力单元不能为空");
        }
        // 获取船舶燃料载重吨位（假设为固定值或从参数中获取）
        double fuelTonnage = 1; // 假设燃料载重吨位为 1 吨

        // 计算每公里燃料消耗量
        CalculationUtils calculationUtils = new CalculationUtils();
        Parameters parameter = parameterMapper.findById(1L); // 从数据库获取参数
        double shipSpeed = calculationUtils.calculateShipSpeed(powerUnit, parameter);
        double fuelConsumptionPerKm = calculationUtils.calculateFuelConsumptionPerKm(
                powerUnit.getRatedPower(), powerUnit.getMinConsumption(), shipSpeed,parameter);
        // 计算续航能力（公里）
        double range = fuelTonnage / fuelConsumptionPerKm;
        log.info("船舶续航能力指标汇总:动力单元ID: [PU{}] 续航能力={}",
                powerUnit.getId(),
                range);
        // 评估燃料可供性（将续航能力映射到 0 到 100 的评分）
        return evaluateFuelAvailability(range);
    }
    /**
     * 评估燃料可供性（将续航能力映射到 0 到 100 的评分）
     *
     * @param range 续航能力（公里）
     * @return 燃料可供性评分（0 到 100）
     */
    private double evaluateFuelAvailability(double range) {
        // 定义续航能力的评分范围
        double minRange = 100; // 最小续航能力（公里）
        double maxRange = 1000; // 最大续航能力（公里）

        // 将续航能力映射到 0 到 100 的评分
        if (range <= minRange) {
            return 0; // 续航能力低于最小值，评分为 0
        } else if (range >= maxRange) {
            return 100; // 续航能力高于最大值，评分为 100
        } else {
            // 线性映射
            return (range - minRange) / (maxRange - minRange) * 100;
        }
    }

    // ======================== 核心评估逻辑=========================
    public double calculateFuelAvailabilityV2(Powerunit powerUnit) {
        if (powerUnit == null) throw new IllegalArgumentException("powerUnit is null");
        Parameters p = parameterMapper.findById(1L);
        if (p == null) throw new RuntimeException("未查询到参数配置（id=1）");

        String fuelType = powerUnit.getFuelType();
        String segment = p.getSegment();

        // 1. 续航可行性校验（门槛逻辑不变）
        CalculationUtils utils = new CalculationUtils();
        double shipSpeed = utils.calculateShipSpeed(powerUnit, p);
        int segmentLenKm = inlandRiverSegmentMapper.selectSegmentLengthBySegment(segment);
        double maxLegKm = segmentLenKm; // 单航段模型（可扩展多航段）

        // 获取该燃料续航时间（从静态配置中取，无则默认24小时）
        double hoursPerTank = FUEL_HOURS_PER_TANK.getOrDefault(fuelType, 24.0);
        double rangeKm = shipSpeed * hoursPerTank;

        // 续航不足安全储备要求，直接返回0
        if (rangeKm < maxLegKm * (1.0 + reserveRate())) {
            return 0.0;
        }

        // 2. 计算船舶年燃料需求量 D_y
        int operatingDaysPerYear = p.getWaterArea().equals("沿海") ? 300 : 350;
        int loadingUnloadingTime = p.getWaterArea().equals("沿海") ? 10 * 24 : 8 * 24;
        double sailingTime = segmentLenKm / Math.max(1e-6, shipSpeed);
        int nTrips = (int) ((operatingDaysPerYear * 24) / (sailingTime + loadingUnloadingTime));
        double annualMileage = nTrips * segmentLenKm;
        double fcPerKm = utils.calculateFuelConsumptionPerKm(
                powerUnit.getRatedPower(), powerUnit.getMinConsumption(), shipSpeed, p
        );
        double Dy = annualMileage * fcPerKm; // 年需求量（吨）

        // 3. 产能充足度 S_prod = min(1, 年供应总量 / 年需求量)
        double annualSupply = FUEL_ANNUAL_SUPPLY.getOrDefault(fuelType, 10000000.0);
        double S_prod = Math.min(1.0, annualSupply / Math.max(1e-6, Dy));

        // 4. 覆盖度 S_cover = 航段覆盖权重×1 + 港口覆盖权重×（可用港口数/总港口数）
        int[] portConfig = SEGMENT_PORT_CONFIG.getOrDefault(segment, new int[]{2, 1});
        int numPortsOnRoute = portConfig[0]; // 沿途总港口数
        int numAvailPorts = portConfig[1]; // 支持该燃料加注的港口数
        double w_seg = 0.6; // 航段覆盖权重（原 avail_cover_w_leg 默认值）
        double w_port = 1.0 - w_seg;
        double legCover = 1.0; // 续航已满足，航段覆盖为1
        double portCover = Math.max(0.0, Math.min(1.0, (double) numAvailPorts / Math.max(1, numPortsOnRoute)));
        double S_cover = w_seg * legCover + w_port * portCover;

        // 5. 运营风险 S_risk = θ1*R_reg + θ2*R_vol + θ3*R_frag
        RiskCoefficient riskCoeff = FUEL_RISK_CONFIG.getOrDefault(
                fuelType, new RiskCoefficient(0.2, 0.5, 0.3)
        );
        double S_risk = theta1() * riskCoeff.regRisk + theta2() * riskCoeff.volRisk + theta3() * riskCoeff.fragRisk;

        // 6. 综合评分（核心逻辑不变）
        double S_avail = 100.0 * (w1() * S_prod + w2() * S_cover + w3() * (1.0 - S_risk));

        // 7. 门槛降级（核心逻辑不变）
        if (S_prod < minProdGate() || S_cover < minCoverGate()) {
            S_avail *= 0.8;
        }

        // 结果截断在0-100之间
        return Math.max(0.0, Math.min(100.0, S_avail));
    }
}