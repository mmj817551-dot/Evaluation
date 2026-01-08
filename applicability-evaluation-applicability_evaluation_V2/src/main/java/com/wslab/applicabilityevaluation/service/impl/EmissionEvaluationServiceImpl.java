package com.wslab.applicabilityevaluation.service.impl;
import com.wslab.applicabilityevaluation.mapper.InlandRiverSegmentMapper;
import com.wslab.applicabilityevaluation.mapper.ParameterMapper;
import com.wslab.applicabilityevaluation.model.dto.*;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.service.EmissionEvaluationService;
import com.wslab.applicabilityevaluation.util.CalculationUtils;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import com.wslab.applicabilityevaluation.exception.ThrowUtils;
import com.wslab.applicabilityevaluation.common.ErrorCode;

import java.text.DecimalFormat;

@Service
@Slf4j
public class EmissionEvaluationServiceImpl implements EmissionEvaluationService {

    private final ParameterMapper parameterMapper;
    private final InlandRiverSegmentMapper inlandRiverSegmentMapper;
    // 类级别定义（避免重复创建）
    private static final DecimalFormat DF = new DecimalFormat("#.######");
    // 通过构造器注入ParameterMapper
    public EmissionEvaluationServiceImpl(ParameterMapper parameterMapper, InlandRiverSegmentMapper inlandRiverSegmentMapper) {
        this.parameterMapper = parameterMapper;
        this.inlandRiverSegmentMapper = inlandRiverSegmentMapper;
    }

    // 常量定义
    public static final double MCR_PERCENTAGE = 0.75;
    public static final double DIESEL_EFFICIENCY = 0.913;
    public static final double STEAM_TURBINE_PERCENTAGE = 0.83;

    @Override
    public double calculateEmission(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew,
                                    GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft){
        // 获取Parameter对象
        Parameters parameter = parameterMapper.findById(1L);  // 假设我们从数据库获取第一个Parameter记录
        double enginePower = getEnginePower(powerUnit); // 获取主机功率
        CalculationUtils calculationUtils = new CalculationUtils();
        double fuelConsumption = calculationUtils.calculateFuelConsumptionPerKm(powerUnit.getRatedPower(), powerUnit.getMinConsumption(), calculationUtils.calculateShipSpeed(powerUnit, parameter),parameter);
        // NOₓ 排放
        double noxEmission = calculateNOxEmission(powerUnit, enginePower,parameter);
        // SOₓ 排放
        double soxEmission = calculateSOxEmission(powerUnit, fuelConsumption);
        // 如果在 ECA 区，应用区域法规
        boolean inECAZone = isInECARegion(parameter.getEcaRegion()); // 假设参数中包含是否在 ECA 区的信息
        //判断是否是内河区域
        String waterArea = parameter.getWaterArea();
        if(waterArea != null && !waterArea.trim().equals("内河")){
            String coastalEmissionLevel = inlandRiverSegmentMapper.selectCoastalEmissionLevelBySegment(parameter.getSegment());
            switch(coastalEmissionLevel){
                case "严格":
                    // 假设严格级别的 NOₓ 和 SOₓ 上限为 0.5%
                    ThrowUtils.throwIf(
                            noxEmission > 0.5,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料氮含量超过 0.05%，不满足内河严格区域要求"
                    );
                    ThrowUtils.throwIf(
                            soxEmission > 0.5,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料硫含量超过 0.05%，不满足内河严格区域要求"
                    );
                    break;
                case "中等":
                    // 假设中等级别的 NOₓ 和 SOₓ 上限为 1%
                    ThrowUtils.throwIf(
                            noxEmission > 1,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料氮含量超过 0.08%，不满足内河中等区域要求"
                    );
                    ThrowUtils.throwIf(
                            soxEmission > 1,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料硫含量超过 0.08%，不满足内河中等区域要求"
                    );
                    break;
                case "宽松":
                    // 假设宽松级别的 NOₓ 和 SOₓ 上限为 2%
                    ThrowUtils.throwIf(
                            noxEmission > 2 ,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料氮含量超过 0.1%，不满足内河宽松区域要求"
                    );
                    ThrowUtils.throwIf(
                            soxEmission > 2,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料硫含量超过 0.1%，不满足内河宽松区域要求"
                    );
                    break;
            }
        }
        // 在 ECA 区域进行筛查
        if (inECAZone) {
            // 检查 NOₓ 排放是否超过 0.1%
            ThrowUtils.throwIf(
                    noxEmission > 0.1,
                    ErrorCode.INVALID_PARAMETER_ERROR,
                    "燃料氮含量超过 0.1%，不满足 ECA 区域要求"
            );
            // 检查 SOₓ 排放是否超过 0.1%
            ThrowUtils.throwIf(
                    soxEmission > 0.1,
                    ErrorCode.INVALID_PARAMETER_ERROR,
                    "燃料硫含量超过 0.1%，不满足 ECA 区域要求"
            );
        }
        // 创建修正系数类(赋默认值)
        CorrectionFactors correctionFactors = new CorrectionFactors(1.0,1.0,1.0,1.0,1.0,1.0);
        // 计算各个部分的排放
        double mainEngineCO2Emission = calculateMainEngineCO2Emission(powerUnit, correctionFactors);
        double auxiliaryEngineCO2Emission = calculateAuxiliaryEngineCO2Emission(powerUnit);
        double electricPropulsionCO2Emission = calculateElectricPropulsionCO2Emission(powerUnit, correctionFactors);
        double electricPropulsionEffectivePower = calculateElectricPropulsionEffectivePower(powerUnit);
        //计算修正系数
        double combinedCorrectionFactor = calculateCombinedCorrectionFactors(correctionFactors,parameter);
        // 计算 Capacity
        double capacity = calculateCapacity(parameter.getDeadWeightTonnage(), parameter.getShipTonnage(), parameter.getShipType());
        //计算航速
        double v_ref = calculationUtils.calculateShipSpeed(powerUnit, parameter);
        //计算轴，齿轮箱，螺旋桨与排放性的关系
        double shaftGearboxPropellerEmission = calculateShaftGearboxPropellerEmission(gearboxNew, propellerNew,grankShaft,intermediateShaft,sternShaft);
        double co2Emission = (((mainEngineCO2Emission + auxiliaryEngineCO2Emission + electricPropulsionCO2Emission  - electricPropulsionEffectivePower)/(combinedCorrectionFactor * capacity * v_ref))+shaftGearboxPropellerEmission);
        // 计算总排放量
        return co2Emission + noxEmission + soxEmission;
    }

    @Override
    public double calculateEmission(Powerunit powerUnit){
        // 获取Parameter对象
        Parameters parameter = parameterMapper.findById(1L);  // 假设我们从数据库获取第一个Parameter记录
        double enginePower = getEnginePower(powerUnit); // 获取主机功率

        CalculationUtils calculationUtils = new CalculationUtils();
        double fuelConsumption = calculationUtils.calculateFuelConsumptionPerKm(
                powerUnit.getRatedPower(), powerUnit.getMinConsumption(), calculationUtils.calculateShipSpeed(powerUnit, parameter),parameter);

        // NOₓ 排放（kg/年）
        double noxEmission = calculateNOxEmission(powerUnit, enginePower,parameter);

        // SOₓ 排放（kg/h）
        double soxEmission = calculateSOxEmission(powerUnit, fuelConsumption);

        // 如果在 ECA 区，应用区域法规
        boolean inECAZone = isInECARegion(parameter.getEcaRegion()); // 假设参数中包含是否在 ECA 区的信息

        // 判断是否是内河区域
        String waterArea = parameter.getWaterArea();
        if (waterArea != null && !waterArea.trim().equals("内河")) {
            String coastalEmissionLevel = inlandRiverSegmentMapper.selectCoastalEmissionLevelBySegment(parameter.getSegment());
            switch (coastalEmissionLevel) {
                case "严格":
                    // 假设严格级别的 NOₓ 和 SOₓ 上限为 0.5%
                    ThrowUtils.throwIf(
                            noxEmission/100000000 > 0.5,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料氮含量超过 0.05%，不满足内河严格区域要求"
                    );
                    ThrowUtils.throwIf(
                            soxEmission/1000000000 > 0.5,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料硫含量超过 0.05%，不满足内河严格区域要求"
                    );
                    break;
                case "中等":
                    // 假设中等级别的 NOₓ 和 SOₓ 上限为 1%
                    ThrowUtils.throwIf(
                            noxEmission/100000000 > 1,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料氮含量超过 0.08%，不满足内河中等区域要求"
                    );
                    ThrowUtils.throwIf(
                            soxEmission/1000000000 > 1,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料硫含量超过 0.08%，不满足内河中等区域要求"
                    );
                    break;
                case "宽松":
                    // 假设宽松级别的 NOₓ 和 SOₓ 上限为 2%
                    ThrowUtils.throwIf(
                            noxEmission/100000000 > 2,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料氮含量超过 0.1%，不满足内河宽松区域要求"
                    );
                    ThrowUtils.throwIf(
                            soxEmission/1000000000 > 2,
                            ErrorCode.INVALID_PARAMETER_ERROR,
                            "燃料硫含量超过 0.1%，不满足内河宽松区域要求"
                    );
                    break;
            }
        }
        if("沿海".equals(waterArea)) {
            // 环渤海专属排放标准
            ThrowUtils.throwIf(
                    soxEmission/100000000 > 0.5,  // 0.5%硫含量上限
                    ErrorCode.INVALID_PARAMETER_ERROR,
                    "燃料硫含量超过0.05%，不满足环渤海水系要求"
            );
            // NOx限制比ECA更严格
            ThrowUtils.throwIf(
                    noxEmission/1000000000 > 0.4,
                    ErrorCode.INVALID_PARAMETER_ERROR,
                    "氮氧化物排放超过0.04%，不满足环渤海水系要求"
            );
        }
        // 在 ECA 区域进行筛查
        if (inECAZone) {
            // 检查 NOₓ 排放是否超过 0.1%
            ThrowUtils.throwIf(
                    noxEmission/100000000 > 0.1,
                    ErrorCode.INVALID_PARAMETER_ERROR,
                    "燃料氮含量超过 0.1%，不满足 ECA 区域要求"
            );
            // 检查 SOₓ 排放是否超过 0.1%
            ThrowUtils.throwIf(
                    soxEmission/100000000 > 0.1,
                    ErrorCode.INVALID_PARAMETER_ERROR,
                    "燃料硫含量超过 0.1%，不满足 ECA 区域要求"
            );
        }

        // 创建修正系数类(赋默认值)
        CorrectionFactors correctionFactors = new CorrectionFactors(1.0, 1.0, 1.0, 1.0, 1.0, 1.0);

        // 计算各个部分的排放
        double mainEngineCO2Emission = calculateMainEngineCO2Emission(powerUnit, correctionFactors);
        double auxiliaryEngineCO2Emission = calculateAuxiliaryEngineCO2Emission(powerUnit);
        double electricPropulsionCO2Emission = calculateElectricPropulsionCO2Emission(powerUnit, correctionFactors);
        double electricPropulsionEffectivePower = calculateElectricPropulsionEffectivePower(powerUnit);

        // 计算修正系数
        double combinedCorrectionFactor = calculateCombinedCorrectionFactors(correctionFactors, parameter);

        // 计算 Capacity
        double capacity = calculateCapacity(parameter.getDeadWeightTonnage(), parameter.getShipTonnage(), parameter.getShipType());

        // 计算航速
        double v_ref = calculationUtils.calculateShipSpeed(powerUnit, parameter);

        log.info("碳氧化物指标汇总:动力单元ID: [PU{}] 主发动机排放={}(kg/h) 辅发动机排放={}(kg/h) 电力推进排放={}(kg/h) 电力推进有效功率={}（kw） 综合修正系数={} 船舶容量={}（吨） 航速={}（海里/小时）",
                powerUnit.getId(),
                DF.format(mainEngineCO2Emission), // 复用DecimalFormat
                DF.format(auxiliaryEngineCO2Emission),
                DF.format(electricPropulsionCO2Emission),
                DF.format(electricPropulsionEffectivePower),
                DF.format(combinedCorrectionFactor),
                DF.format(capacity),
                DF.format(v_ref));
        // 计算总 CO₂ 排放量（千克每吨・海里，表示每载重一吨货物航行一海里所排放的二氧化碳量）
        double co2Emission = (mainEngineCO2Emission + auxiliaryEngineCO2Emission + electricPropulsionCO2Emission - electricPropulsionEffectivePower) / (combinedCorrectionFactor * capacity * v_ref);

        log.info("排放性指标汇总:动力单元ID: [PU{}] 碳氧化物={} 氮氧化物={} 硫氧化物={}",
                powerUnit.getId(),
                DF.format(co2Emission), // 复用DecimalFormat
                DF.format(noxEmission/calculateOperationalHours(powerUnit)),
                DF.format(soxEmission));
        // 计算总排放量()
        return co2Emission + noxEmission/calculateOperationalHours(powerUnit) + soxEmission;
    }

    // 主机二氧化碳排放计算(目前只考虑一台主机，返回值单位kg/h)
    private double calculateMainEngineCO2Emission(Powerunit powerUnit, CorrectionFactors correctionFactors) {
        // 获取补偿船舶特殊设计因素的修正系数fj
        double specialDesignCorrectionFactor = correctionFactors.getSpecialDesignCorrectionFactor();
        //获取主机功率
        double enginePower = getEnginePower(powerUnit);
        // 获取主机燃料碳转换因子
        double fuelCarbonFactor = powerUnit.getCarbonConversionFactor();
        // 获取主机燃油消耗率
        double fuelConsumptionRate = MCR_PERCENTAGE * powerUnit.getMinConsumption();
        return specialDesignCorrectionFactor * enginePower * fuelCarbonFactor * fuelConsumptionRate;
    }

    private static double getEnginePower(Powerunit powerUnit) {
        String powerType = powerUnit.getPowerType();
        // 获取主机功率
        return switch (powerType) {
            case "电力柴油混合动力系统" -> STEAM_TURBINE_PERCENTAGE * (powerUnit.getRatedPower() / DIESEL_EFFICIENCY);
            case "绿色甲醇", "灰色甲醇","柴油","低硫柴油","高硫柴油", "lng", "氨", "动力电池系统电机", "氢气燃料电池系统电机", "液化天然气柴油混合动力系统",
                 "氢燃料电池电力混合动力系统" -> MCR_PERCENTAGE * powerUnit.getRatedPower(); // 假设MCR为最大连续额定功率的75%
            case "蒸汽涡轮" -> STEAM_TURBINE_PERCENTAGE * powerUnit.getRatedPower(); // 蒸汽涡轮功率的83%
            case "LNG内燃机动力系统","生物柴油内燃机动力系统","生物甲醇内燃机动力系统","氨内燃机动力系统","氢内燃机动力系统",
                 "氢燃料电池系统","甲醇燃料电池系统","氨燃料电池系统","LNG燃料电池系统","磷酸铁锂动力电池系统",
                 "三元锂动力电池系统","锰酸锂动力电池系统","钛酸锂动力电池系统","LNG-电动混合动力系统",
                 "燃料电池-电动混合动力系统"-> MCR_PERCENTAGE * powerUnit.getRatedPower();
            case "柴油-电动混合动力系统","柴油-LNG-电动混合动力系统" -> STEAM_TURBINE_PERCENTAGE * (powerUnit.getRatedPower() / DIESEL_EFFICIENCY);
            default -> throw new IllegalArgumentException("未知的动力类别: " + powerType);
        };
    }

    // 辅机二氧化碳排放计算(目前只考虑一台辅机，并且主辅机为同一型号，返回值单位kg/h)
    private double calculateAuxiliaryEngineCO2Emission(Powerunit powerUnit) {
        //计算推进功率
        double totalPropulsionPower = calculatePropulsionPower(powerUnit);
        //计算辅机功率
        double enginePowerAe = calculateAuxiliaryEnginePower(totalPropulsionPower);
        // 获取辅机燃料碳转换因子
        double fuelCarbonFactorAe = powerUnit.getCarbonConversionFactor();
        // 获取辅机燃油消耗率
        double fuelConsumptionRateAe = 0.5 * powerUnit.getMinConsumption();
        return enginePowerAe * fuelCarbonFactorAe * fuelConsumptionRateAe;
    }

    // 电力推进系统二氧化碳排放计算，返回值单位kg/h
    private double calculateElectricPropulsionCO2Emission(Powerunit powerUnit, CorrectionFactors correctionFactors) {
        // 获取补偿船舶特殊设计因素的修正系数fj
        double specialDesignCorrectionFactor = correctionFactors.getSpecialDesignCorrectionFactor();
        //计算推进功率
        double shaftMotorPower = 8700;
        //发电机的加权平均效率
        double averageGeneratorEfficiency = fetchGeneratorEfficiency(powerUnit);
        //计算电机推进功率(PTI取轴马达的平均值)
        double PTI = ((MCR_PERCENTAGE * shaftMotorPower) / averageGeneratorEfficiency);
        //计算总推进功率
        double totalPropulsionPower = powerUnit.getRatedPower() + (PTI/0.75);
        //计算辅机功率
        double enginePowerAe = calculateAuxiliaryEnginePower(totalPropulsionPower);
        //电力推进系统的有效功率修正因子feff,默认取1.0
        double f_eff = 1.0;
        //计算电力推进系统的有效功率的修正值总和(废热回收系统为例)
        double sum_eff_PAE_eff = f_eff * 0.15 * enginePowerAe;
        // 获取燃料碳转换因子
        double fuelCarbonFactorAe = powerUnit.getCarbonConversionFactor();
        // 获取燃油消耗率
        double fuelConsumptionRateAe = 0.5 * powerUnit.getMinConsumption();
        return (specialDesignCorrectionFactor * PTI - sum_eff_PAE_eff) * (fuelCarbonFactorAe * fuelConsumptionRateAe);
    }
    private double fetchGeneratorEfficiency(Powerunit powerUnit) {
        String powerSystem = powerUnit.getPowerSystem();
        if (powerSystem == null || powerSystem.isEmpty()) {
            throw new IllegalArgumentException("动力系统类型不能为空");
        }
        return switch (powerSystem.toLowerCase()) {
            case "低碳/零碳内燃机" -> 0.4;
            case "动力电池系统" -> 0.95;
            case "燃料电池系统" -> 0.75;
            case "混合动力系统" -> 0.8;
            default -> 0.4086; // 默认值
        };
    }

    // 电力推进系统的有效功率计算
    private double calculateElectricPropulsionEffectivePower(Powerunit powerUnit) {
        //电力推进系统的有效功率修正因子feff,默认取1.0
        double f_eff = 1.0;
        //0.75主机功率下创新型能效技术用于推进的输出功率(废热回收系统为例，采用0.75作为比例)
        double P_eff = 0.75 * MCR_PERCENTAGE * powerUnit.getRatedPower();
        // 获取主机燃料碳转换因子
        double fuelCarbonFactor = powerUnit.getCarbonConversionFactor();
        // 获取主机燃油消耗率
        double fuelConsumptionRate = MCR_PERCENTAGE * powerUnit.getMinConsumption();
        return f_eff * P_eff * fuelCarbonFactor * fuelConsumptionRate;
    }

    // 计算总推进功率
    private double calculatePropulsionPower(Powerunit powerUnit) {
        //轴马达平均功率
        double shaftMotorPower = 8700;
        //发电机的加权平均效率
        double averageGeneratorEfficiency = 0.4086;
        return ((MCR_PERCENTAGE * shaftMotorPower) / averageGeneratorEfficiency) / MCR_PERCENTAGE
                + powerUnit.getRatedPower();
    }
    // 计算辅机功率
    private double calculateAuxiliaryEnginePower(double totalPropulsionPower) {
        if (totalPropulsionPower >= 10000) {
            return 0.025 * totalPropulsionPower + 250;
        } else {
            return 0.05 * totalPropulsionPower;
        }
    }

    // 新的修正系数计算函数
    private double calculateCombinedCorrectionFactors(CorrectionFactors correctionFactors,Parameters parameter ) {
        double fi = calculateFi(correctionFactors.getCapacityCorrectionFactor());
        double fc = calculateFc(correctionFactors.getCargoHoldCorrectionFactor(), parameter);
        double fw = calculateFw(correctionFactors.getSeaStateCorrectionFactor());
        double fl = calculateFl(correctionFactors.getCargoHandlingCorrectionFactor());
        double fm = calculateFm(correctionFactors.getIceStrengtheningCorrectionFactor(), parameter);
        return fi * fc * fw * fl * fm;
    }

    // 各修正系数的具体计算逻辑
    private double calculateFi(double defaultFi) {
        return defaultFi;
    }

    private double calculateFc(double defaultFc,Parameters parameter) {
        // 舱容量修正系数的计算逻辑
        // 计算R值
        double R = parameter.getShipTonnage() / parameter.getDeadWeightTonnage();
        String shipType = parameter.getShipType();  // 从Parameter对象中获取船型

        switch (shipType.toLowerCase()) {
            case "液货船": // 化学品船
                if (R < 0.98) {
                    return Math.pow(R, -0.7) - 0.014;
                } else {
                    return 1.0;
                }
            case "液化天然气运输船": // 用于散装载运液化天然气的船
                return Math.pow(R, -0.56);
            case "客滚船": // DWT/GT比小于0.25的客滚船
                double R_roPax = parameter.getDeadWeightTonnage() / parameter.getShipTonnage();
                if (R_roPax < 0.25) {
                    return 1 + Math.pow((R_roPax / 0.25), -0.8);
                } else {
                    return 1.0; // 假设如果R大于等于0.25，系数为1
                }
            case "散货船": // R小于0.55的散货船（如木屑船）
                if (R < 0.55) {
                    return Math.pow(R, -0.15);
                } else {
                    return defaultFc; // 如果R大于等于0.55，使用默认值
                }
            default:
                // 非液货船型或不在上述分类中的船型，返回默认的修正系数
                return defaultFc;
        }
    }

    private double calculateFw(double defaultFw) {
        // 航速降低修正系数的计算逻辑
        return defaultFw;
    }

    private double calculateFl(double defaultFl) {
        // 杂货船补偿系数的计算逻辑
        return defaultFl;
    }

    private double calculateFm(double defaultFm, Parameters parameter) {
        String shipType = parameter.getShipType();
        return (shipType.equalsIgnoreCase("IA Super") || shipType.equalsIgnoreCase("IA")) ? 1.05 : defaultFm;
    }

    // 计算Capacity
    private double calculateCapacity(double dwt, double gt, String shipType) {
        try {
            return switch (shipType.toLowerCase()) {
                case "散货船", "液货船", "气体运输船", "lng运输船", "滚装货船", "冷藏货船", "杂货船", "兼用船" -> dwt;
                case "客船", "邮轮" -> gt;
                case "集装箱船" -> 0.7 * dwt;
                default -> throw new IllegalArgumentException("不支持计算的船型: " + shipType);
            };
        } catch (Exception e) {
            throw new RuntimeException("计算Capacity时发生错误: " + e.getMessage(), e);
        }
    }


    // 轴、齿轮箱、螺旋桨排放计算函数
    private double calculateShaftGearboxPropellerEmission(GearboxNew gearboxNew, PropellerNew propellerNew,
                                                          GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft) {
        // 假设轴、齿轮箱、螺旋桨的价格与排放量成反比关系
        double priceGrankshaft = grankShaft.getPrice();
        double priceIntermediateShaft = intermediateShaft.getPrice();
        double priceSternShaft = sternShaft.getPrice();
        double priceGearbox = gearboxNew.getPrice();
        double pricePropeller = propellerNew.getPrice();

        // 排放系数，可以根据实际情况调整
        double emissionFactor = 1e1;  // 一个假设的系数

        // 根据价格反比计算排放，价格越高，排放越低
        double emissionContribution = emissionFactor / (priceGrankshaft + priceIntermediateShaft + priceSternShaft + priceGearbox + pricePropeller);

        return emissionContribution ;
    }

    //氮氧化物（NOₓ）计算(单位为kg/年)
    private double calculateNOxEmission(Powerunit powerUnit, double enginePower ,Parameters parameter) {
        String fuelType = powerUnit.getFuelType();
        String waterArea = parameter.getWaterArea(); // 直接获取水域类型
        double NOxEmissionFactor = getNOxEmissionFactor(fuelType,waterArea) ; // 获取氮氧化物排放因子 (g/kWh)
        // 将排放因子从 g/kWh 转换为 kg/kWh
        double NOxEmissionFactorInKg = NOxEmissionFactor / 1000;
        double operationalHours = calculateOperationalHours(powerUnit); // 年运行小时数
        log.info("氮氧化物指标汇总:动力单元ID: [PU{}] 功率={}（kw） 排放因子={}（kg/kWh）",
                powerUnit.getId(),
                DF.format(enginePower), // 复用DecimalFormat
                DF.format(NOxEmissionFactorInKg));
        return enginePower * NOxEmissionFactorInKg * operationalHours; // 排放量 = 功率 × 排放因子 × 运行时间（年排放量）
    }

    // 根据燃料类型获取 NOₓ 排放因子
    private double getNOxEmissionFactor(String fuelType,String waterArea) {
        return switch (fuelType.toLowerCase()) { // 忽略大小写
            case "高硫油" -> waterArea.equals("沿海") ? 1.2 : 1.3;
            case "低硫油" -> waterArea.contains("沿海") ? 0.8 : 0.9;
            case "柴油" -> 1.0;   // g/kWh，常规柴油排放
            case "lng" -> 0.25;     // g/kWh，LNG大幅降低NOₓ排放
            case "绿色甲醇", "灰色甲醇", "甲醇" -> 0.15; // g/kWh，甲醇燃料的NOₓ排放较低
            case "氢", "蓝氢" -> 0.0; // 零排放，无直接NOₓ生成
            case "磷酸铁锂电池" -> 0.0; // 电池系统无直接排放
            case "电力柴油混动" -> 0.5; // 假设值，柴油部分贡献NOₓ排放
            case "液化天然气柴油混动", "lng和柴油" -> 0.4; // LNG和柴油混合排放
            case "氨" -> 0.0; // 氨直接燃烧零NOₓ排放，但需关注间接生成
            case "氢燃料电池电力混动" -> 0.05; // 假设值，主要来自燃料辅助排放
            case "生物柴油" -> 0.8; // g/kWh，生物柴油排放相对较低
            case "三元锂电池", "钛酸锂电池","锰酸锂电池" -> 0.0; // 电池技术无直接NOₓ排放
            case "柴油和lng和电力" -> 0.3; // 假设值，多种燃料组合的排放
            case "生物甲醇" -> 0.12; // g/kWh，生物甲醇排放更低
            case "氨和柴油" -> 0.4; // 假设值，氨和柴油混合燃烧
            default -> throw new IllegalArgumentException("未知的燃料类型: " + fuelType);
        };
    }
    // 计算年运行小时数
    private double calculateOperationalHours(Powerunit powerUnit) {
        return powerUnit.getServiceLife() * 365 * 24 * 0.8; // 假设年运行时间为总时间的 80%
    }

    //硫氧化物（SOₓ）计算
    private double calculateSOxEmission(Powerunit powerUnit, double fuelConsumption) {
        String fuelType = powerUnit.getFuelType();
        double sulfurContent = getSulfurContent(fuelType); // 获取燃料硫含量 (%)
        double emissionFactor = 2.0; // 转化因子：1% 硫对应约 2g/kg 的 SOₓ（g/kg）
        log.info("硫氧化物指标汇总:动力单元ID: [PU{}] 燃料消耗量={}（吨）硫含量={}（%） 转化因子={}g/kg",
                powerUnit.getId(),
                DF.format(fuelConsumption),
                DF.format(sulfurContent),
                DF.format(emissionFactor));
        return fuelConsumption * sulfurContent * emissionFactor; // 排放量 = 燃料消耗量 × 硫含量 × 转化因子
    }

    // 根据燃料类型获取硫含量
    private double getSulfurContent(String fuelType) {
        return switch (fuelType.toLowerCase()) {
            case "高硫油" -> 3.5; // 高硫油含硫量 3.5%
            case "低硫油" -> 0.5; // 低硫油含硫量 0.5%
            case "柴油" -> 0.2; // 常规柴油含硫量 0.2%
            case "lng" -> 0.0; // LNG 零硫排放
            case "绿色甲醇", "甲醇", "灰色甲醇", "生物甲醇" -> 0.0; // 甲醇为零硫排放
            case "氢", "蓝氢" -> 0.0; // 氢为零硫排放
            case "磷酸铁锂电池", "三元锂电池", "钛酸锂电池","锰酸锂电池" -> 0.0; // 电池系统无硫排放
            case "电力柴油混动" -> 0.1; // 混合动力中柴油部分贡献硫排放
            case "液化天然气柴油混动", "lng和柴油" -> 0.05; // LNG 和柴油混合排放
            case "柴油和lng和电力" -> 0.07; // 假设值，多燃料混合含硫量
            case "氨" -> 0.0; // 氨为零硫排放
            case "氢燃料电池电力混动" -> 0.0; // 氢和电力混合无硫排放
            case "生物柴油" -> 0.1; // 生物柴油含硫量较低，假设为 0.1%
            case "氨和柴油" -> 0.15; // 氨和柴油混合燃烧，柴油部分贡献硫含量
            default -> throw new IllegalArgumentException("未知的燃料类型: " + fuelType);
        };
    }

    private boolean isInECARegion(String region) {
        return switch (region.toLowerCase()) {
            case "波罗的海", "北海", "北美eca", "加勒比海eca" -> true;
            default -> false;
        };
    }
}
