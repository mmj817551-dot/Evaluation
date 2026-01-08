package com.wslab.applicabilityevaluation.util;
import com.wslab.applicabilityevaluation.exception.BusinessException;
import com.wslab.applicabilityevaluation.mapper.*;
import com.wslab.applicabilityevaluation.model.dto.Individual;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.service.EconomicEvaluationService;
import com.wslab.applicabilityevaluation.service.EmissionEvaluationService;
import com.wslab.applicabilityevaluation.service.SafetyEvaluationService;
import com.wslab.applicabilityevaluation.service.FuelAvailabilityEvaluationService;
import com.wslab.applicabilityevaluation.service.TechnologyMaturityEvaluationService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.text.DecimalFormat;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * FitnessEvaluator 类，用于评估每个个体的适应度（五个评估指标）。
 */
@Component
@Slf4j
public class FitnessEvaluator {

    private final EconomicEvaluationService economicService;
    private final EmissionEvaluationService emissionService;
    private final SafetyEvaluationService safetyService;
    private final FuelAvailabilityEvaluationService fuelAvailabilityService;
    private final TechnologyMaturityEvaluationService technologyMaturityService;

    private Map<Long, Powerunit> powerUnitCache;
    private Map<Integer, GearboxNew> gearboxCache;
    private Map<Integer, GrankShaft> grankShaftCache;
    private Map<Integer, IntermediateShaft> intermediateShaftCache;
    private Map<Integer, SternShaft> sternShaftCache;
    private Map<Integer, PropellerNew> propellerCache;
    // 类级别定义（避免重复创建）
    private static final DecimalFormat DF = new DecimalFormat("#.##");

    // 通过构造函数注入各服务和Mapper
    @Autowired
    public FitnessEvaluator(EconomicEvaluationService economicService,
                            EmissionEvaluationService emissionService,
                            SafetyEvaluationService safetyService,
                            FuelAvailabilityEvaluationService fuelAvailabilityService,
                            TechnologyMaturityEvaluationService technologyMaturityService,
                            PowerUnitMapper powerUnitMapper, GearboxNewMapper gearboxNewMapper, PropellerNewMapper propellerNewMapper, GrankShaftMapper grankShaftMapper, IntermediateShaftMapper intermediateShaftMapper, SternShaftMapper sternShaftMapper) {
        this.economicService = economicService;
        this.emissionService = emissionService;
        this.safetyService = safetyService;
        this.fuelAvailabilityService = fuelAvailabilityService;
        this.technologyMaturityService = technologyMaturityService;
        // 初始化缓存
        this.powerUnitCache = powerUnitMapper.findAll().stream().collect(Collectors.toMap(Powerunit::getId, p -> p));
        this.gearboxCache = gearboxNewMapper.selectList(null).stream().collect(Collectors.toMap(GearboxNew::getId, g -> g));
        this.grankShaftCache = grankShaftMapper.selectList(null).stream().collect(Collectors.toMap(GrankShaft::getId, g -> g));
        this.intermediateShaftCache = intermediateShaftMapper.selectList(null).stream().collect(Collectors.toMap(IntermediateShaft::getId, i -> i));
        this.sternShaftCache = sternShaftMapper.selectList(null).stream().collect(Collectors.toMap(SternShaft::getId, s -> s));
        this.propellerCache = propellerNewMapper.selectList(null).stream().collect(Collectors.toMap(PropellerNew::getId, p -> p));
    }
    public FitnessEvaluator(EconomicEvaluationService economicService,
                            EmissionEvaluationService emissionService,
                            SafetyEvaluationService safetyService,
                            FuelAvailabilityEvaluationService fuelAvailabilityService,
                            TechnologyMaturityEvaluationService technologyMaturityService,
                            PowerUnitMapper powerUnitMapper) {
        this.economicService = economicService;
        this.emissionService = emissionService;
        this.safetyService = safetyService;
        this.fuelAvailabilityService = fuelAvailabilityService;
        this.technologyMaturityService = technologyMaturityService;
        // 初始化缓存
        this.powerUnitCache = powerUnitMapper.findAll().stream().collect(Collectors.toMap(Powerunit::getId, p -> p));
        this.gearboxCache = null; // 显式初始化为 null
        this.grankShaftCache = null; // 显式初始化为 null
        this.intermediateShaftCache = null; // 显式初始化为 null
        this.sternShaftCache = null; // 显式初始化为 null
        this.propellerCache = null; // 显式初始化为 null
    }

    /**
     * 评估个体的适应度。
     * @param individual 要评估的个体
     * @return 适应度数组，包含五个评估指标的得分
     */
    public double[] evaluate(Individual individual) {
        double emissionFitness = Double.MAX_VALUE; // 默认值，表示不符合排放性要求
        // 从缓存中获取组件对象
        Powerunit powerUnit = powerUnitCache.get((long) individual.getEngineId());
        GearboxNew gearboxNew = gearboxCache.get(individual.getGearboxId());
        GrankShaft grankShaft = grankShaftCache.get(individual.getGrankShaftId());
        IntermediateShaft intermediateShaft = intermediateShaftCache.get(individual.getIntermediateShaftId());
        SternShaft sternShaft = sternShaftCache.get(individual.getSternShaftId());
        PropellerNew propellerNew = propellerCache.get(individual.getPropellerId());

        if (powerUnit == null || gearboxNew == null || grankShaft == null || intermediateShaft == null || sternShaft == null || propellerNew == null) {
            throw new IllegalStateException("Invalid individual with missing components.");
        }
        // 传入五大服务类进行适应度计算
        double economicFitness = economicService.calculateEconomic(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        // 排放性计算，捕获异常
        try {
            emissionFitness = emissionService.calculateEmission(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
            emissionFitness = (emissionFitness > 0) ? 1.0 / emissionFitness : Double.MAX_VALUE; // 反转处理仅在计算成功时应用
        } catch (BusinessException e) {
            log.warn("排放性评估异常，设置默认值为不合规: " + e.getMessage());
            emissionFitness = Double.MIN_VALUE; // 异常时保持最小
        }
        double safetyFitness = safetyService.calculateSafety(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        double fuelAvailabilityFitness = fuelAvailabilityService.calculateFuelAvailability(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        double technologyMaturityFitness = technologyMaturityService.calculateTechnologyMaturity(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        //log.info("Fitness values for individual: economic={}, emission={}, safety={}, fuelAvailability={}, technologyMaturity={}",
        //        economicFitness, emissionFitness, safetyFitness, fuelAvailabilityFitness, technologyMaturityFitness);
        // 返回包含五个指标的适应度数组
        return new double[]{economicFitness, emissionFitness, safetyFitness, fuelAvailabilityFitness, technologyMaturityFitness};
    }
    /**
     * 评估个体的适应度（仅针对 engineId）。
     * @param individual 要评估的个体
     * @return 适应度数组，包含五个评估指标的得分
     */
    public double[] evaluateForEngineOnly(Individual individual) {
        double emissionFitness = Double.MAX_VALUE; // 默认值，表示不符合排放性要求

        // 从缓存中获取组件对象（仅 engineId）
        Powerunit powerUnit = powerUnitCache.get((long) individual.getEngineId());

        if (powerUnit == null) {
            throw new IllegalStateException("Invalid individual with missing engine component.");
        }

        // 传入五大服务类进行适应度计算（仅使用 engineId）
        //double economicFitness = economicService.calculateEconomic(powerUnit);
        double economicFitness = economicService.calculateGreenVsDieselDeltaCost(powerUnit);

        // 排放性计算，捕获异常
        try {
            emissionFitness = emissionService.calculateEmission(powerUnit);
            emissionFitness = (emissionFitness > 0) ? 1.0 / emissionFitness : Double.MAX_VALUE; // 反转处理仅在计算成功时应用
        } catch (BusinessException e) {
            log.warn("排放性评估异常，设置默认值为不合规: " + e.getMessage());
            emissionFitness = Double.MIN_VALUE; // 异常时保持最小
        }

        double safetyFitness = safetyService.calculateSafety(powerUnit);
        double fuelAvailabilityFitness = fuelAvailabilityService.calculateFuelAvailabilityV2(powerUnit);
        double technologyMaturityFitness = technologyMaturityService.calculateTechnologyMaturity(powerUnit);

        log.info("评估结果汇总:动力单元ID: [PU{}] 经济性={} 排放性={} 安全性={} 燃料可供性={} 技术成熟度={}",
                individual.getEngineId(),
                DF.format(economicFitness),
                DF.format(emissionFitness),
                DF.format(safetyFitness),
                DF.format(fuelAvailabilityFitness),
                DF.format(technologyMaturityFitness));
        // 返回包含五个指标的适应度数组
        return new double[]{economicFitness, emissionFitness, safetyFitness, fuelAvailabilityFitness, technologyMaturityFitness};
    }
}
