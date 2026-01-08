package com.wslab.applicabilityevaluation.service.impl;
import com.wslab.applicabilityevaluation.mapper.*;
import com.wslab.applicabilityevaluation.model.dto.*;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.model.vo.*;
import com.wslab.applicabilityevaluation.service.*;
import com.wslab.applicabilityevaluation.util.CalculationUtils;
import com.wslab.applicabilityevaluation.util.ParetoUtil;
import com.wslab.applicabilityevaluation.util.NSGA2Algorithm;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import java.util.concurrent.*;
import java.util.stream.Collectors;
/**
 * 评估服务的具体实现类，负责协调各指标的计算、结果存储和帕累托最优解。
 */
@Service
@Slf4j
public class EvaluationServiceImpl implements EvaluationService {

    private final EconomicEvaluationService economicService;

    private final EmissionEvaluationService emissionService;

    private final SafetyEvaluationService safetyService;

    private final FuelAvailabilityEvaluationService fuelAvailabilityService;

    private final TechnologyMaturityEvaluationService technologyMaturityService;

    private final EvaluationResultMapper evaluationResultMapper;

    private final PowerUnitMapper powerUnitMapper;

    private final GearboxNewMapper gearboxNewMapper;

    private final PropellerNewMapper propellerNewMapper;

    private final GrankShaftMapper grankShaftMapper;

    private final IntermediateShaftMapper intermediateShaftMapper;

    private final SternShaftMapper sternShaftMapper;

    private final ParameterMapper parameterMapper;

    private final ParetoFrontMapper paretoFrontMapper;

    private final IndividualResultMapper individualResultMapper;

    private final Nsga2ResultMapper nsga2ResultMapper;

    private final InlandRiverSegmentMapper inlandRiverSegmentMapper;

    // 类级别定义（避免重复创建）
    private static final DecimalFormat DF = new DecimalFormat("#.##");

    public EvaluationServiceImpl(EconomicEvaluationService economicService, EmissionEvaluationService emissionService, SafetyEvaluationService safetyService, FuelAvailabilityEvaluationService fuelAvailabilityService, TechnologyMaturityEvaluationService technologyMaturityService, EvaluationResultMapper evaluationResultMapper, PowerUnitMapper powerUnitMapper, GearboxNewMapper gearboxNewMapper, PropellerNewMapper propellerNewMapper, GrankShaftMapper grankShaftMapper, IntermediateShaftMapper intermediateShaftMapper, ParameterMapper parameterMapper, ParetoFrontMapper paretoFrontMapper, IndividualResultMapper individualResultMapper
            , Nsga2ResultMapper nsga2ResultMapper, SternShaftMapper sternShaftMapper, InlandRiverSegmentMapper inlandRiverSegmentMapper) {
        this.economicService = economicService;
        this.emissionService = emissionService;
        this.safetyService = safetyService;
        this.fuelAvailabilityService = fuelAvailabilityService;
        this.technologyMaturityService = technologyMaturityService;
        this.evaluationResultMapper = evaluationResultMapper;
        this.powerUnitMapper = powerUnitMapper;
        this.gearboxNewMapper = gearboxNewMapper;
        this.propellerNewMapper = propellerNewMapper;
        this.grankShaftMapper = grankShaftMapper;
        this.intermediateShaftMapper = intermediateShaftMapper;
        this.sternShaftMapper = sternShaftMapper;
        this.parameterMapper = parameterMapper;
        this.paretoFrontMapper = paretoFrontMapper;
        this.individualResultMapper = individualResultMapper;
        this.nsga2ResultMapper = nsga2ResultMapper;
        this.inlandRiverSegmentMapper = inlandRiverSegmentMapper;
    }

    /**
     * 计算五个指标的值，并将结果保存到数据库。
     *
     * @return 计算完成的评估结果对象。
     */
    @Override
    public List<NSGA2ResultVO> calculateAndSaveIndicators() {
        log.info("开始计算并保存评估指标...");
        // 清空全局帕累托前沿，以避免旧数据干扰
        ParetoUtil.clearGlobalParetoFront(); // 清理帕累托前沿
        // 获取各个表格中的参数列表
        List<Powerunit> powerUnits = powerUnitMapper.findAll();
        List<GearboxNew> gearboxNews = gearboxNewMapper.selectList(null);
        List<PropellerNew> propellerNews = propellerNewMapper.selectList(null);
        List<GrankShaft> grankShafts = grankShaftMapper.selectList(null);
        List<IntermediateShaft> intermediateShafts = intermediateShaftMapper.selectList(null);
        List<SternShaft> sternShafts = sternShaftMapper.selectList(null);

        log.info("组件列表加载完成：动力单元数量={}，齿轮箱数量={}，螺旋桨数量={}，曲轴数量={}，中间轴数量={}，尾轴数量={}",
                powerUnits.size(), gearboxNews.size(), propellerNews.size(), grankShafts.size(), intermediateShafts.size(), sternShafts.size());

        Parameters parameter = parameterMapper.findById(1L);
        String waterArea = parameter.getWaterArea();
        String shipType = parameter.getShipType();
        String segment = parameter.getSegment();
        log.info("加载水域参数：{}, 加载船型参数：{} ,加载航段参数：{}", waterArea, shipType, segment);

        // 根据 waterArea 、船型、航段筛选各个列表
        filterComponentsByWaterAreaAndShipType(powerUnits, gearboxNews, propellerNews, grankShafts, intermediateShafts, sternShafts, waterArea, shipType, segment);

        log.info("根据水域和船型筛选后组件数量：动力单元数量={}，齿轮箱数量={}，螺旋桨数量={}，曲轴数量={}，中间轴数量={}，尾轴数量={}",
                powerUnits.size(), gearboxNews.size(), propellerNews.size(), grankShafts.size(), intermediateShafts.size(), sternShafts.size());

        try {
            log.info("计算开始：逐步处理每个组件组合并更新帕累托前沿");

            // 遍历所有组件组合
            for (Powerunit powerUnit : powerUnits) {
                for (GearboxNew gearbox : gearboxNews) {
                    for (PropellerNew propeller : propellerNews) {
                        for (GrankShaft grankShaft : grankShafts) {
                            for (IntermediateShaft intermediateShaft : intermediateShafts) {
                                for (SternShaft sternShaft : sternShafts) {

                                    // 构建唯一组合 ID
                                    String id = generateCombinationId(powerUnit, gearbox, propeller, grankShaft, intermediateShaft, sternShaft);

                                    try {
                                        // 捕获可能的计算异常
                                        EvaluationResult result = calculateEvaluationResult(
                                                id, powerUnit, gearbox, propeller, grankShaft, intermediateShaft, sternShaft
                                        );

                                        // 调用新的帕累托筛选逻辑，逐步更新全局帕累托前沿
                                        ParetoUtil.updateParetoFrontWithSingleResult(result);


                                    } catch (Exception e) {
                                        // 记录并跳过当前计算，继续下一轮
                                        log.error("计算评估结果时发生异常，跳过该计算，id={}，错误信息：{}", id, e.getMessage());
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // 获取最终的帕累托前沿结果
            List<Paretofront> globalParetoFront = ParetoUtil.getGlobalParetoFront();

            log.info("开始保存帕累托结果到数据库...");
            saveParetoFrontToDatabase(globalParetoFront); // 保存帕累托前沿结果到数据库

            log.info("开始保存帕累托结果转化输出...");
            List<NSGA2ResultVO> resultVOs = new ArrayList<>();
            for (Paretofront paretofrontresult : globalParetoFront) {
                resultVOs.add(this.createNSGA2ResultVO(
                        paretofrontresult.getId(),
                        paretofrontresult.getEconomicValue(),
                        paretofrontresult.getEmissionValue(),
                        paretofrontresult.getSafetyValue(),
                        paretofrontresult.getFuelAvailabilityValue(),
                        paretofrontresult.getTechnologyMaturityValue()
                ));
            }

            log.info("评估指标计算和保存成功完成。");
            return resultVOs;

        } catch (Exception e) {
            log.error("计算和保存评估指标时发生错误：{}", e.getMessage(), e);
            return Collections.emptyList();
        }
    }

    /**
     * 执行遍历法评估并返回帕累托最优解,只考虑动力单元组件
     *
     * @return 帕累托最优解列表。
     */
    @Override
    public List<NSGA2ResultVO> calculateAndSaveIndicatorsSingle() {
        log.info("优化评估开始计算并保存评估指标...");

        // 清空全局帕累托前沿，以避免旧数据干扰
        ParetoUtil.clearGlobalParetoFront(); // 清理帕累托前沿
        // 获取动力单元列表
        List<Powerunit> powerUnits = powerUnitMapper.findAll();

        log.info("组件列表加载完成：动力单元数量={}", powerUnits.size());

        Parameters parameter = parameterMapper.findById(1L);
        String waterArea = parameter.getWaterArea();
        String shipType = parameter.getShipType();
        String segment = parameter.getSegment();
        String minSpeedRequirement = parameter.getMinSpeedRequirement();
        double deadWeightTonnage = parameter.getDeadWeightTonnage();
        double shipTonnage = parameter.getShipTonnage();
        log.info("加载水域参数：{}, 加载船型参数：{} ,加载航段参数：{},加载最低航速要求：{},加载船舶载重吨位：{},加载船舶吨位：{}",
                waterArea, shipType, segment,minSpeedRequirement,deadWeightTonnage,shipTonnage);
        // 根据 waterArea 、船型、航段等筛选动力单元列表
        filterComponentsByWaterAreaAndShipType(powerUnits, waterArea, shipType, segment, minSpeedRequirement, deadWeightTonnage, shipTonnage);
        log.info("根据水域、船型、航速筛选后动力单元数量：{}", powerUnits.size());

        try {
            log.info("计算开始：逐步处理每个动力单元并更新帕累托前沿");

            // 遍历所有动力单元
            for (Powerunit powerUnit : powerUnits) {

                // 构建唯一组合 ID
                String id = generateCombinationId(powerUnit);

                try {
                    // 捕获可能的计算异常
                    EvaluationResult result = calculateEvaluationResult(id, powerUnit);
                    // 调用新的帕累托筛选逻辑，逐步更新全局帕累托前沿
                    ParetoUtil.updateParetoFrontWithSingleResult(result);

                } catch (Exception e) {
                    // 记录并跳过当前计算，继续下一轮
                    log.error("优化计算评估结果时发生异常，跳过该计算，id={}，错误信息：{}", id, e.getMessage());
                }
            }
            // 获取最终的帕累托前沿结果
            List<Paretofront> globalParetoFront = ParetoUtil.getGlobalParetoFront();
            log.info("开始保存优化评估帕累托结果到数据库...");
            // 批量保存帕累托最优解到数据库
            try {
                // 判断表是否为空
                if (!paretoFrontMapper.isEmpty()) {
                    // 如果表不为空，先清空表中的数据
                    paretoFrontMapper.deleteAll();
                    log.info("Successfully cleared  the Paretofront result table.");
                }
                paretoFrontMapper.saveBatch(globalParetoFront); // 批量保存帕累托最优解
                log.info("Successfully saved all Paretofront results.");
            } catch (Exception e) {
                log.error("Error while saving Paretofront results", e);
            }
            log.info("开始保存优化评估帕累托结果转化输出...");
            List<NSGA2ResultVO> resultVOs = new ArrayList<>();
            for (Paretofront paretofrontresult : globalParetoFront) {
                    resultVOs.add(this.createNSGA2ResultVOByPowerunit(
                            paretofrontresult.getId(),
                            paretofrontresult.getEconomicValue(),
                            paretofrontresult.getEmissionValue(),
                            paretofrontresult.getSafetyValue(),
                            paretofrontresult.getFuelAvailabilityValue(),
                            paretofrontresult.getTechnologyMaturityValue()
                    ));
            }
            log.info("优化评估指标计算和保存成功完成。");
            return resultVOs;
        } catch (Exception e) {
            log.error("优化评估计算和保存评估指标时发生错误：{}", e.getMessage(), e);
            return Collections.emptyList();
        }
    }
    /**
     * 生成组合 ID
     */
    private String generateCombinationId(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew, GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft) {
        return "PU" + powerUnit.getId()
                + "-GB" + gearboxNew.getId()
                + "-PR" + propellerNew.getId()
                + "-GS" + grankShaft.getId()
                + "-IS" + intermediateShaft.getId()
                + "-SS" + sternShaft.getId();
    }
    /**
     * 生成ID
     */
    private String generateCombinationId(Powerunit powerUnit) {
        return "PU" + powerUnit.getId();
    }

    /**
     * 计算评估结果
     */
    private EvaluationResult calculateEvaluationResult(String id, Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew, GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft) {
        double economicValue = economicService.calculateEconomic(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        double emissionValue = emissionService.calculateEmission(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        double safetyValue = safetyService.calculateSafety(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        double fuelAvailabilityValue = fuelAvailabilityService.calculateFuelAvailability(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        double technologyMaturityValue = technologyMaturityService.calculateTechnologyMaturity(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
        return new EvaluationResult(id, economicValue, emissionValue, safetyValue, fuelAvailabilityValue, technologyMaturityValue);
    }
    /**
     * 计算评估结果
     * @param id 动力单元id
     * @param powerUnit
     * @return 包含评估指标的评估结果对象
     */
    private EvaluationResult calculateEvaluationResult(String id, Powerunit powerUnit) {
        //double economicValue = economicService.calculateEconomic(powerUnit);
        double economicValue = economicService.calculateGreenVsDieselDeltaCost(powerUnit);
        double emissionValue = emissionService.calculateEmission(powerUnit);
        double safetyValue = safetyService.calculateSafety(powerUnit);
        double fuelAvailabilityValue = fuelAvailabilityService.calculateFuelAvailabilityV2(powerUnit);
        double technologyMaturityValue = technologyMaturityService.calculateTechnologyMaturity(powerUnit);
        log.info("评估结果汇总:动力单元ID: [{}] 动力单元型号：{} 经济性={} 排放性={} 安全性={} 燃料可供性={} 技术成熟度={}",
                id,
                powerUnit.getModel(),
                DF.format(economicValue),
                DF.format(emissionValue),
                DF.format(safetyValue),
                DF.format(fuelAvailabilityValue),
                DF.format(technologyMaturityValue));
        return new EvaluationResult(id, economicValue, emissionValue, safetyValue, fuelAvailabilityValue, technologyMaturityValue);
    }


    private void saveParetoFrontToDatabase(List<Paretofront> paretoFront) {
        final int batchSize = 2000;
        final int threadCount = 4; // 控制线程池大小
        ExecutorService executorService = Executors.newFixedThreadPool(threadCount);
        Semaphore semaphore = new Semaphore(threadCount); // 控制并发线程数
        try {
            for (int i = 0; i < paretoFront.size(); i += batchSize) {
                final int start = i; // 保存起始索引为 effectively final
                final int end = Math.min(i + batchSize, paretoFront.size());
                final List<Paretofront> batchList = paretoFront.subList(start, end); // 取子列表

                // 获取信号量
                semaphore.acquire();

                // 提交任务到线程池
                executorService.submit(() -> {
                    try {
                        paretoFrontMapper.saveBatch(batchList); // 执行批量插入
                        log.info("Successfully saved batch from {} to {} records to the database.", start, end);
                    } catch (Exception e) {
                        log.error("Error saving batch to database: {}", e.getMessage(), e);
                    } finally {
                        semaphore.release(); // 确保信号量总能被释放
                    }
                });
            }
        } catch (Exception e) {
            log.error("Error during batch insert: {}", e.getMessage(), e);
        } finally {
            // 关闭线程池并等待任务完成
            executorService.shutdown();
            try {
                if (!executorService.awaitTermination(1, TimeUnit.HOURS)) {
                    log.warn("Executor service did not terminate in the specified time.");
                    executorService.shutdownNow(); // 强制关闭线程池
                }
            } catch (InterruptedException e) {
                log.error("Error shutting down executor service: {}", e.getMessage(), e);
                executorService.shutdownNow(); // 再次尝试强制关闭
            }
        }
    }

    /**
     * 筛选组件函数
     * @param powerUnits
     * @param gearboxNews
     * @param propellerNews
     * @param grankShafts
     * @param intermediateShafts
     * @param sternShafts
     * @param waterArea
     * @param shipType
     * @param segment
     */
    private void filterComponentsByWaterAreaAndShipType(List<Powerunit> powerUnits, List<GearboxNew> gearboxNews, List<PropellerNew> propellerNews, List<GrankShaft> grankShafts, List<IntermediateShaft> intermediateShafts, List<SternShaft> sternShafts, String waterArea,String shipType ,String segment) {
        if (waterArea != null) {
            powerUnits.removeIf(powerUnit -> !isWaterAreaMatch(powerUnit.getApplicableWaterArea(), waterArea));
            gearboxNews.removeIf(gearboxNew -> !isWaterAreaMatch(gearboxNew.getApplicableWaterArea(), waterArea));
            propellerNews.removeIf(propellerNew -> !isWaterAreaMatch(propellerNew.getApplicableWaterArea(), waterArea));
            grankShafts.removeIf(grankShaft -> !isWaterAreaMatch(grankShaft.getApplicableWaterArea(), waterArea));
            intermediateShafts.removeIf(intermediateShaft -> !isWaterAreaMatch(intermediateShaft.getApplicableWaterArea(), waterArea));
            sternShafts.removeIf(sternShaft -> !isWaterAreaMatch(sternShaft.getApplicableWaterArea(), waterArea));
        }
        if (shipType != null) {
            powerUnits.removeIf(powerUnit ->
                    !isShipTypeMatch(powerUnit.getApplicableShipType(), shipType)
            );
        }
        if(segment != null){
            String applicableShipTonnage = inlandRiverSegmentMapper.selectApplicableShipTonnageBySegment(segment);
            powerUnits.removeIf(powerunit ->
                    !isShipTonnageMatch(powerunit.getApplicableShipTonnage(),applicableShipTonnage)
            );
        }
    }

    /**
     * 筛选组件
     * @param powerUnits
     * @param waterArea
     * @param shipType
     * @param segment
     * @param segment
     * @param segment
     * @param segment
     */
    private void filterComponentsByWaterAreaAndShipType(List<Powerunit> powerUnits,String waterArea,String shipType ,String segment,
                                                        String minSpeed,Double deadWeightTonnage,Double shipTonnage) {
        if (waterArea != null) {
            powerUnits.removeIf(powerUnit -> !isWaterAreaMatch(powerUnit.getApplicableWaterArea(), waterArea));
        }
        if (shipType != null) {
            powerUnits.removeIf(powerUnit ->
                    !isShipTypeMatch(powerUnit.getApplicableShipType(), shipType)
            );
        }
        if(segment != null){
            String applicableShipTonnage = inlandRiverSegmentMapper.selectApplicableShipTonnageBySegment(segment);
            powerUnits.removeIf(powerunit ->
                    !isShipTonnageMatch(powerunit.getApplicableShipTonnage(),applicableShipTonnage)
            );
        }
        //根据水域、船速、吨位、载重吨位限制功率的计算方法
        if(minSpeed != null && deadWeightTonnage != null && shipTonnage != null)
        {
            double minSpeedKnots = CalculationUtils.getFixedSpeed(waterArea, minSpeed);
            // 1：计算排水量Δ（图片步骤1）
            double displacement = deadWeightTonnage + shipTonnage;
            // 2.计算最小功率功率(Kw)
            double basePower = (Math.pow(minSpeedKnots, 3) * Math.sqrt(displacement))/1000;
            powerUnits.removeIf(powerUnit ->
                    powerUnit.getRatedPower() < basePower * 1.2
            );
        }
    }
   //@Override
   //public List<NSGA2ResultVO>  calculateAndSaveIndicators() {
   //    // 获取各个表格中的参数列表
   //    List<Powerunit> powerUnits = powerUnitMapper.findAll();
   //    List<GearboxNew> gearboxNews = gearboxNewMapper.selectList(null);
   //    List<PropellerNew> propellerNews = propellerNewMapper.selectList(null);
   //    List<GrankShaft> grankShafts = grankShaftMapper.selectList(null);
   //    List<IntermediateShaft> intermediateShafts = intermediateShaftMapper.selectList(null);
   //    List<SternShaft> sternShafts = sternShaftMapper.selectList(null);
   //    Parameters parameter = parameterMapper.findById(1L);
   //    String waterArea = parameter.getWaterArea();
   //    // 使用日志记录统计信息
   //    log.info("筛选前各组件数量：动力单元数量：{}，齿轮箱数量：{}，螺旋桨数量：{}，曲轴数量：{}，中间轴数量：{}，尾轴数量：{}",
   //            powerUnits.size(), gearboxNews.size(), propellerNews.size(), grankShafts.size(), intermediateShafts.size(), sternShafts.size());
   //    // 根据 waterArea 筛选各个列表
   //    if (waterArea != null) {
   //        powerUnits.removeIf(powerUnit -> !isWaterAreaMatch(powerUnit.getApplicableWaterArea(), waterArea));

   //        gearboxNews.removeIf(gearboxNew -> !isWaterAreaMatch(gearboxNew.getApplicableWaterArea(), waterArea));

   //        propellerNews.removeIf(propellerNew -> !isWaterAreaMatch(propellerNew.getApplicableWaterArea(), waterArea));

   //        grankShafts.removeIf(grankShaft -> !isWaterAreaMatch(grankShaft.getApplicableWaterArea(), waterArea));

   //        intermediateShafts.removeIf(intermediateShaft -> !isWaterAreaMatch(intermediateShaft.getApplicableWaterArea(), waterArea));

   //        sternShafts.removeIf(sternShaft -> !isWaterAreaMatch(sternShaft.getApplicableWaterArea(), waterArea));
   //    }
   //    // 使用日志记录统计信息
   //    log.info("筛选后各组件数量：动力单元数量：{}，齿轮箱数量：{}，螺旋桨数量：{}，曲轴数量：{}，中间轴数量：{}，尾轴数量：{}",
   //            powerUnits.size(), gearboxNews.size(), propellerNews.size(), grankShafts.size(), intermediateShafts.size(), sternShafts.size());
   //    // 对各型号进行排列组合
   //    List<EvaluationResult> results = new ArrayList<>();
   //    // 遍历所有组件进行组合
   //    for (Powerunit powerUnit : powerUnits) {
   //        if (powerUnit == null) {
   //            logger.error("发现空的 Powerunit 对象，跳过处理！");
   //            continue;
   //        }
   //        logger.debug("Processing Powerunit ID: " + powerUnit.getId());

   //        for (GearboxNew gearboxNew : gearboxNews) {
   //            if (gearboxNew == null) {
   //                logger.error("发现空的 GearboxNew 对象，跳过处理！");
   //                continue;
   //            }
   //            logger.debug("Processing GearboxNew ID: " + gearboxNew.getId());

   //            for (PropellerNew propellerNew : propellerNews) {
   //                if (propellerNew == null) {
   //                    logger.error("发现空的 PropellerNew 对象，跳过处理！");
   //                    continue;
   //                }
   //                logger.debug("Processing PropellerNew ID: " + propellerNew.getId());

   //                for (GrankShaft grankShaft : grankShafts) {
   //                    if (grankShaft == null) {
   //                        logger.error("发现空的 GrankShaft 对象，跳过处理！");
   //                        continue;
   //                    }
   //                    logger.debug("Processing GrankShaft ID: " + grankShaft.getId());

   //                    for (IntermediateShaft intermediateShaft : intermediateShafts) {
   //                        if (intermediateShaft == null) {
   //                            logger.error("发现空的 IntermediateShaft 对象，跳过处理！");
   //                            continue;
   //                        }
   //                        logger.debug("Processing IntermediateShaft ID: " + intermediateShaft.getId());

   //                        for (SternShaft sternShaft : sternShafts) {
   //                            if (sternShaft == null) {
   //                                logger.error("发现空的 SternShaft 对象，跳过处理！");
   //                                continue;
   //                            }
   //                            logger.debug("Processing SternShaft ID: " + sternShaft.getId());

   //                            try {
   //                                // 生成ID，由各个组件的型号拼接而成
   //                                String id = "PU" + powerUnit.getId()
   //                                        + "-GB" + gearboxNew.getId()
   //                                        + "-PR" + propellerNew.getId()
   //                                        + "-GS" + grankShaft.getId()
   //                                        + "-IS" + intermediateShaft.getId()
   //                                        + "-SS" + sternShaft.getId();

   //                                // 计算各指标的值
   //                                double economicValue = economicService.calculateEconomic(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
   //                                double emissionValue = emissionService.calculateEmission(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
   //                                double safetyValue = safetyService.calculateSafety(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
   //                                double fuelAvailabilityValue = fuelAvailabilityService.calculateFuelAvailability(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);
   //                                double technologyMaturityValue = technologyMaturityService.calculateTechnologyMaturity(powerUnit, gearboxNew, propellerNew, grankShaft, intermediateShaft, sternShaft);

   //                                // 创建评估结果对象并设置各指标的值
   //                                EvaluationResult result = new EvaluationResult(id, economicValue, emissionValue, safetyValue, fuelAvailabilityValue, technologyMaturityValue);

   //                                // 添加结果到列表中
   //                                results.add(result);
   //                                logger.info("完成评估组合 ID: " + id);

   //                            } catch (BusinessException e) {
   //                                // 捕获业务异常，记录警告日志，继续处理下一个组合
   //                                logger.warn("评估过程中出现业务异常，跳过当前组合 ID: "
   //                                        + powerUnit.getId() + "-" + gearboxNew.getId() + "-" + propellerNew.getId()
   //                                        + "-" + grankShaft.getId() + "-" + intermediateShaft.getId() + "-" + sternShaft.getId()
   //                                        + "。错误信息: " + e.getMessage() + "，错误码: " + e.getCode(), e);
   //                            } catch (Exception e) {
   //                                // 捕获其他异常，记录错误日志，继续处理下一个组合
   //                                logger.error("评估过程中出现未知异常，跳过当前组合 ID: "
   //                                        + powerUnit.getId() + "-" + gearboxNew.getId() + "-" + propellerNew.getId()
   //                                        + "-" + grankShaft.getId() + "-" + intermediateShaft.getId() + "-" + sternShaft.getId()
   //                                        + "。错误信息: " + e.getMessage(), e);
   //                            }
   //                        }
   //                    }
   //                }
   //            }
   //        }
   //    }

   //    //for (Powerunit powerUnit : powerUnits){
   //    //    logger.info("Processing Powerunit: " + powerUnit.toString());
   //    //    // 检查当前的powerUnit是否为null
   //    //    if (powerUnit == null) {
   //    //        logger.error("Powerunit at index " + powerUnits.indexOf(powerUnit) + " is null.");
   //    //        continue;  // 跳过null对象，继续处理下一个
   //    //    }
   //    //    for (Shaft shaft : shafts) {
   //    //        // 处理当前的 Shaft
   //    //        logger.info("Processing Shaft: " + shaft.toString());
   //    //        // 检查当前的 Shaft 是否为 null
   //    //        if (shaft == null) {
   //    //            logger.error("Shaft at index " + shafts.indexOf(shaft) + " is null.");
   //    //            continue; // 跳过 null 对象，继续处理下一个
   //    //        }
   //    //        for (Gearbox gearbox : gearboxes) {
   //    //            // 处理当前的 Gearbox
   //    //            logger.info("Processing Gearbox: " + gearbox.toString());
   //    //            // 检查当前的 Gearbox 是否为 null
   //    //            if (gearbox == null) {
   //    //                logger.error("Gearbox at index " + gearboxes.indexOf(gearbox) + " is null.");
   //    //                continue; // 跳过 null 对象，继续处理下一个
   //    //            }
   //    //            for (Propeller propeller : propellers) {
   //    //                // 处理当前的 Propeller
   //    //                logger.info("Processing Propeller: " + propeller.toString());
   //    //                // 检查当前的 Propeller 是否为 null
   //    //                if (propeller == null) {
   //    //                    logger.error("Propeller at index " + propellers.indexOf(propeller) + " is null.");
   //    //                    continue; // 跳过 null 对象，继续处理下一个
   //    //                }
   //    //                try {
   //    //                    // 生成ID，由各个组件的型号拼接而成
   //    //                    String id = "PU" + powerUnit.getId() + "-GB" + gearbox.getId() + "-SH" + shaft.getId() + "-PR" + propeller.getId();
//
   //    //                    // 计算各指标的值
   //    //                    double economicValue = economicService.calculateEconomic(powerUnit, shaft, gearbox, propeller);
   //    //                    double emissionValue = emissionService.calculateEmission(powerUnit, shaft, gearbox, propeller); // 可能抛出异常
   //    //                    double safetyValue = safetyService.calculateSafety(powerUnit, shaft, gearbox, propeller);
   //    //                    double fuelAvailabilityValue = fuelAvailabilityService.calculateFuelAvailability(powerUnit, shaft, gearbox, propeller);
   //    //                    double technologyMaturityValue = technologyMaturityService.calculateTechnologyMaturity(powerUnit, shaft, gearbox, propeller);
//
   //    //                    // 创建评估结果对象并设置各指标的值
   //    //                    EvaluationResult result = new EvaluationResult(id, economicValue, emissionValue, safetyValue, fuelAvailabilityValue, technologyMaturityValue);
//
   //    //                    // 添加结果到列表中
   //    //                    results.add(result);
//
   //    //                } catch (BusinessException e) {
   //    //                    // 捕获异常后，记录日志并退出当前组合的计算
   //    //                    logger.warn("评估过程中排放业务计算异常，跳过当前组合: " + e.getMessage() + "，错误码: " + e.getCode(), e);
   //    //                }
   //    //            }
   //    //        }
   //    //    }
   //    //}
   //    // 批量保存计算结果到数据库
   //    //try {
   //    //    // 判断表是否为空
   //    //    if (!evaluationResultMapper.isEmpty()) {
   //    //        // 如果表不为空，先清空表中的数据
   //    //        evaluationResultMapper.deleteAll();
   //    //        logger.info("Successfully cleared the evaluation result table.");
   //    //    }
   //    //    evaluationResultMapper.saveBatch(results);
   //    //    logger.info("Successfully saved all evaluation results.");
   //    //} catch (Exception e) {
   //    //    logger.error("Error while saving evaluation results", e);
   //    //}

   //    // 使用工具类进行帕累托优化筛选
   //    List<Paretofront> paretoFrontResults = ParetoUtil.calculateParetoFront(results);

   //    // 批量保存帕累托最优解到数据库
   //    try {
   //        // 判断表是否为空
   //        if (!paretoFrontMapper.isEmpty()) {
   //            // 如果表不为空，先清空表中的数据
   //            paretoFrontMapper.deleteAll();
   //            logger.info("Successfully cleared  the Paretofront result table.");
   //        }
   //        paretoFrontMapper.saveBatch(paretoFrontResults); // 批量保存帕累托最优解
   //        logger.info("Successfully saved all Paretofront results.");
   //    } catch (Exception e) {
   //        logger.error("Error while saving Paretofront results", e);
   //    }
   //    // 创建 NSGA2ResultVO 列表
   //    List<NSGA2ResultVO> resultVOs = new ArrayList<>();
   //    for (Paretofront paretofrontresult : paretoFrontResults) {
   //        NSGA2ResultVO resultVO = this.createNSGA2ResultVO(
   //                paretofrontresult.getId(),
   //                paretofrontresult.getEconomicValue(),
   //                paretofrontresult.getEmissionValue(),
   //                paretofrontresult.getSafetyValue(),
   //                paretofrontresult.getFuelAvailabilityValue(),
   //                paretofrontresult.getTechnologyMaturityValue()
   //        );
   //        resultVOs.add(resultVO);
   //    }
   //    return resultVOs;
   //}

    /**
     * 获取生成方案
     * @return 评估结果列表。
     */
    @Override
    public List<EvaluationResultVO> getAllResults() {
        List<EvaluationResult> results = evaluationResultMapper.findAll();
        List<EvaluationResultVO> resultVOs = new ArrayList<>();

        for (EvaluationResult evaluationResult : results) {
            String id = evaluationResult.getId();
            String[] components = id.split("-");
            Long powerUnitId = Long.parseLong(components[0].substring(2)); // 去掉 "PU" 前缀
            Long gearboxId = Long.parseLong(components[1].substring(2));   // 去掉 "GB" 前缀
            Long propellerId = Long.parseLong(components[2].substring(2)); // 去掉 "PR" 前缀
            Long grankShaftId = Long.parseLong(components[3].substring(2)); // 去掉 "GS" 前缀
            Long intermediateShaftId = Long.parseLong(components[4].substring(2)); // 去掉 "IS" 前缀
            Long sternShaftId = Long.parseLong(components[5].substring(2)); // 去掉 "SS" 前缀
            // 通过 engineId 查询对应的 Powerunit 信息
            Powerunit powerUnit = powerUnitMapper.findById(powerUnitId);
            // 通过 PropellerId 查询对应的 Propeller 信息
            PropellerNew propellerNew = propellerNewMapper.selectById(propellerId);
            // 通过 ShaftId 查询对应的 Shaft 信息
            GrankShaft grankShaft = grankShaftMapper.selectById(grankShaftId);
            IntermediateShaft intermediateShaft = intermediateShaftMapper.selectById(intermediateShaftId);
            SternShaft sternShaft = sternShaftMapper.selectById(sternShaftId);
            // 通过 GearboxId 查询对应的 Gearbox 信息
            GearboxNew gearboxNew = gearboxNewMapper.selectById(gearboxId);

            EvaluationResultVO resultVO = new EvaluationResultVO();
            resultVO.setPowerUnitModel(powerUnit.getModel());
            resultVO.setGearboxModel(gearboxNew.getModel());
            resultVO.setPropellerModel(propellerNew.getModel());
            resultVO.setGrankShaftModel(grankShaft.getModel());
            resultVO.setIntermediateShaftModel(intermediateShaft.getModel());
            resultVO.setSternShaftModel(sternShaft.getTailShaftModel());
            resultVO.setId(id);
            resultVOs.add(resultVO);
        }
        return resultVOs;
    }

    /**
     * 对所有评估结果进行帕累托优化筛选，返回最优解集合。
     * @return 帕累托最优解列表。
     */
    @Override
    public List<Paretofront> getParetoOptimalSolutions() {
        return paretoFrontMapper.findAll();
    }

    /**
     * 运行NSGA-II进行多目标优化，返回优化后的个体列表。
     * 这里不进行种群初始化，直接调用NSGA2Algorithm。
     * @return NSGA-II算法的最优解个体列表。
     */
    @Override
    public List<NSGA2ResultVO> runNSGA2Optimization() {
        // 直接调用NSGA-II算法进行优化
        NSGA2Algorithm algorithm = new NSGA2Algorithm(economicService, emissionService, safetyService, fuelAvailabilityService, technologyMaturityService, powerUnitMapper,gearboxNewMapper,propellerNewMapper,grankShaftMapper,intermediateShaftMapper,sternShaftMapper);
        List<Individual> paretoOptimalSolutions = algorithm.runNSGA2();
        // 日志记录优化结果
        log.info("NSGA-II optimization completed. Optimized population size: {}", paretoOptimalSolutions.size());
        // 获取帕累托前沿第一层(rank == 1)的数据
        Parameters parameter = parameterMapper.findById(1L);
        String waterArea = parameter.getWaterArea();
        String segment = parameter.getSegment();
        String applicableShipTonnage = inlandRiverSegmentMapper.selectApplicableShipTonnageBySegment(segment);
        List<Individual> filteredFront = paretoOptimalSolutions.stream()
                .filter(individual -> individual.getRank() == 1)
                .peek(individual -> individual.setId("PU" + individual.getEngineId() + "-GB" + individual.getGearboxId() + "-PR" + individual.getPropellerId()+"-GS" + individual.getGrankShaftId() + "-IS" +individual.getIntermediateShaftId() + "-SS" + individual.getSternShaftId() ))
                .filter(individual -> isValidForWaterArea(individual, waterArea,applicableShipTonnage))
                .collect(Collectors.toList());
        // 日志记录筛选结果
        log.info("Filtered individuals based on waterArea ({}). Size after filtering: {}", waterArea, filteredFront.size());

        // 批量保存最优解到数据库，减少单条插入操作
        try {
            // 判断表是否为空
            if (!individualResultMapper.isEmpty()) {
                // 如果表不为空，先清空表中的数据
                individualResultMapper.deleteAll();
                log.info("Successfully cleared the NSGA-II result table.");
            }
            if (filteredFront.isEmpty()) {
                log.warn("No valid NSGA-II results found for the given water area.");
                NSGA2ResultVO emptyResult = new NSGA2ResultVO();
                emptyResult.setMessage("No valid results found. Please verify input conditions.");
                return List.of(emptyResult); // 返回包含状态信息的对象
            }
            individualResultMapper.saveBatch(filteredFront);  // 假设有批量保存方法
            log.info("Successfully saved all NSGA-II results.");
        } catch (Exception e) {
            log.error("Error while saving NSGA-II results.", e);
        }

        // 创建 NSGA2ResultVO 列表
        List<NSGA2ResultVO> resultVOs = new ArrayList<>();

        // 遍历帕累托前沿的个体，查询PowerUnit信息，并填充到NSGA2ResultVO对象中
        for (Individual individual : filteredFront) {
            NSGA2ResultVO resultVO = this.createNSGA2ResultVO(
                    individual.getId(),
                    individual.getEconomicValue(),
                    individual.getEmissionValue(),
                    individual.getSafetyValue(),
                    individual.getFuelAvailabilityValue(),
                    individual.getTechnologyMaturityValue()
            );
            // 添加到返回结果列表中
            resultVOs.add(resultVO);
        }
        return resultVOs;
    }

    /**
     * 运行NSGA-II进行多目标优化，返回优化后的个体列表。
     * @return NSGA-II算法的最优解个体列表。
     */
    @Override
    public List<NSGA2ResultVO> runNSGA2OptimizationSingle() {
        // 直接调用NSGA-II算法进行优化（只传入 powerUnitMapper）
        NSGA2Algorithm algorithm = new NSGA2Algorithm(economicService, emissionService, safetyService, fuelAvailabilityService, technologyMaturityService, powerUnitMapper);
        List<Individual> paretoOptimalSolutions = algorithm.runNSGA2Single();

        // 日志记录优化结果
        log.info("NSGA-II optimization completed. Optimized population size: {}", paretoOptimalSolutions.size());

        // 获取帕累托前沿第一层(rank == 1)的数据
        Parameters parameter = parameterMapper.findById(1L);
        String waterArea = parameter.getWaterArea();
        String segment = parameter.getSegment();
        String minSpeed = parameter.getMinSpeedRequirement(); // 新增：获取航速等级参数
        Double deadWeightTonnage = parameter.getDeadWeightTonnage(); // 新增：载重吨位
        Double shipTonnage = parameter.getShipTonnage(); // 新增：船舶吨位
        String applicableShipTonnage = inlandRiverSegmentMapper.selectApplicableShipTonnageBySegment(segment);

        // 过滤帕累托前沿个体，并设置个体ID（只保留 engineId）
        List<Individual> filteredFront = paretoOptimalSolutions.stream()
                .filter(individual -> individual.getRank() == 1)
                .peek(individual -> individual.setId("PU" + individual.getEngineId())) // 只设置 engineId
                .filter(individual -> {
                    boolean baseValid = isValidForWaterAreaOnly(individual, waterArea, applicableShipTonnage);
                    boolean powerValid = true;
                    if (minSpeed != null && deadWeightTonnage != null && shipTonnage != null) {
                        Powerunit powerUnit = powerUnitMapper.findById((long) individual.getEngineId());
                        powerValid = checkPowerRequirement(
                                powerUnit,
                                waterArea,
                                minSpeed,
                                deadWeightTonnage,
                                shipTonnage
                        );
                    }
                    return baseValid && powerValid;
                })
                .collect(Collectors.toList());

        // 日志记录筛选结果
        log.info("Filtered individuals based on waterArea ({}). Size after filtering: {}", waterArea, filteredFront.size());

        // 批量保存最优解到数据库，减少单条插入操作
        try {
            // 判断表是否为空
            if (!individualResultMapper.isEmpty()) {
                // 如果表不为空，先清空表中的数据
                individualResultMapper.deleteAll();
                log.info("Successfully cleared the NSGA-II result table.");
            }
            if (filteredFront.isEmpty()) {
                log.warn("No valid NSGA-II results found for the given water area.");
                NSGA2ResultVO emptyResult = new NSGA2ResultVO();
                emptyResult.setMessage("No valid results found. Please verify input conditions.");
                return List.of(emptyResult); // 返回包含状态信息的对象
            }
            individualResultMapper.saveBatch(filteredFront);  // 假设有批量保存方法
            log.info("Successfully saved all NSGA-II results.");
        } catch (Exception e) {
            log.error("Error while saving NSGA-II results.", e);
        }

        // 创建 NSGA2ResultVO 列表
        List<NSGA2ResultVO> resultVOs = new ArrayList<>();

        // 遍历帕累托前沿的个体，查询 PowerUnit 信息，并填充到 NSGA2ResultVO 对象中
        for (Individual individual : filteredFront) {
            NSGA2ResultVO resultVO = this.createNSGA2ResultVOByPowerunit(
                    individual.getId(),
                    individual.getEconomicValue(),
                    individual.getEmissionValue(),
                    individual.getSafetyValue(),
                    individual.getFuelAvailabilityValue(),
                    individual.getTechnologyMaturityValue()
            );
            // 添加到返回结果列表中
            resultVOs.add(resultVO);
        }
        return resultVOs;
    }


    @Override
    public double calculateReliability() {
        // Step 1: 获取帕累托最优解和NSGA-II的最优解
        List<Paretofront> paretoResults = paretoFrontMapper.findAll();
        List<Nsga2Result> nsga2Results = nsga2ResultMapper.selectList(null);

        // 检查是否有数据
        if (paretoResults.isEmpty() || nsga2Results.isEmpty()) {
            log.error("无法找到Pareto或NSGA-II的结果，无法计算可信度");
            return 0.0;
        }

        // Step 2: 计算最大值和最小值
        double[] paretoMaxValues = calculateMaxValues(paretoResults);
        double[] paretoMinValues = calculateMinValues(paretoResults);
        double[] nsga2MaxValues = calculateMaxValuesForNSGA(nsga2Results);
        double[] nsga2MinValues = calculateMinValuesForNSGA(nsga2Results);

        // Step 3: 归一化并计算加权值
        Paretofront bestParetoResult = null;
        double maxParetoEvaluation = Double.MIN_VALUE;
        for (Paretofront result : paretoResults) {
            result.normalize(paretoMaxValues, paretoMinValues);  // 归一化
            result.calculateWeightedSum();  // 加权计算
            double weightedSum = result.getWeightedSum();
            if (weightedSum > maxParetoEvaluation) {
                maxParetoEvaluation = weightedSum;
                bestParetoResult = result;
            }
        }

        Nsga2Result bestNsga2Result = null;
        double maxNsga2Evaluation = Double.MIN_VALUE;
        for (Nsga2Result result : nsga2Results) {
            result.normalize(nsga2MaxValues, nsga2MinValues);  // 归一化
            result.calculateWeightedSum();  // 加权计算
            double weightedSum = result.getWeightedSum();
            if (weightedSum > maxNsga2Evaluation) {
                maxNsga2Evaluation = weightedSum;
                bestNsga2Result = result;
            }
        }

        // Step 4: 计算评估可信度
        double reliability = 1 - Math.abs((maxNsga2Evaluation - maxParetoEvaluation) / Math.max(maxNsga2Evaluation, maxParetoEvaluation));

        // 输出最优结果的组合号和最大分数
        log.info("Pareto最优组合号: {}, 最大评估分数: {}", bestParetoResult != null ? bestParetoResult.getId() : "N/A", maxParetoEvaluation);
        log.info("NSGA-II最优组合号: {}, 最大评估分数: {}", bestNsga2Result != null ? bestNsga2Result.getId() : "N/A", maxNsga2Evaluation);
        log.info("计算的评估可信度为: {}", reliability);

        // Step 5: 清空表格
        try {
            paretoFrontMapper.deleteAll();  // 清空Pareto最优解表格
            individualResultMapper.deleteAll();  // 清空NSGA-II最优解表格
            log.info("Successfully cleared Paretofront and NSGA-II result tables.");
        } catch (Exception e) {
            log.error("Error while clearing Paretofront or NSGA-II result tables.", e);
        }

        return reliability;
    }

    // 计算 Paretofront 的最大值
    private double[] calculateMaxValues(List<Paretofront> results) {
        double[] maxValues = new double[5];
        for (Paretofront result : results) {
            maxValues[0] = Math.max(maxValues[0], result.getEconomicValue());
            maxValues[1] = Math.max(maxValues[1], result.getEmissionValue());
            maxValues[2] = Math.max(maxValues[2], result.getSafetyValue());
            maxValues[3] = Math.max(maxValues[3], result.getFuelAvailabilityValue());
            maxValues[4] = Math.max(maxValues[4], result.getTechnologyMaturityValue());
        }
        return maxValues;
    }

    // 计算 Paretofront 的最小值
    private double[] calculateMinValues(List<Paretofront> results) {
        double[] minValues = new double[5];
        for (Paretofront result : results) {
            minValues[0] = Math.min(minValues[0], result.getEconomicValue());
            minValues[1] = Math.min(minValues[1], result.getEmissionValue());
            minValues[2] = Math.min(minValues[2], result.getSafetyValue());
            minValues[3] = Math.min(minValues[3], result.getFuelAvailabilityValue());
            minValues[4] = Math.min(minValues[4], result.getTechnologyMaturityValue());
        }
        return minValues;
    }

    // 同理计算 NSGA 的最大值和最小值
    private double[] calculateMaxValuesForNSGA(List<Nsga2Result> results) {
        double[] maxValues = new double[5];
        for (Nsga2Result result : results) {
            maxValues[0] = Math.max(maxValues[0], result.getEconomicValue());
            maxValues[1] = Math.max(maxValues[1], result.getEmissionValue());
            maxValues[2] = Math.max(maxValues[2], result.getSafetyValue());
            maxValues[3] = Math.max(maxValues[3], result.getFuelAvailabilityValue());
            maxValues[4] = Math.max(maxValues[4], result.getTechnologyMaturityValue());
        }
        return maxValues;
    }

    private double[] calculateMinValuesForNSGA(List<Nsga2Result> results) {
        double[] minValues = new double[5];
        for (Nsga2Result result : results) {
            minValues[0] = Math.min(minValues[0], result.getEconomicValue());
            minValues[1] = Math.min(minValues[1], result.getEmissionValue());
            minValues[2] = Math.min(minValues[2], result.getSafetyValue());
            minValues[3] = Math.min(minValues[3], result.getFuelAvailabilityValue());
            minValues[4] = Math.min(minValues[4], result.getTechnologyMaturityValue());
        }
        return minValues;
    }


    /**
     * 验证个体是否符合指定的水域要求。
     *
     * @param individual 个体
     * @param waterArea 当前水域
     * @return 是否符合水域要求
     */
    private boolean isValidForWaterArea(Individual individual, String waterArea,String targetApplicableShipTonnage) {
        // 获取个体的组件
        Powerunit powerUnit = powerUnitMapper.findById((long) individual.getEngineId());
        GearboxNew gearbox = gearboxNewMapper.selectById((long) individual.getGearboxId());
        GrankShaft grankShaft = grankShaftMapper.selectById((long) individual.getGrankShaftId());
        IntermediateShaft intermediateShaft = intermediateShaftMapper.selectById((long) individual.getIntermediateShaftId());
        SternShaft sternShaft = sternShaftMapper.selectById((long) individual.getSternShaftId());
        PropellerNew propeller = propellerNewMapper.selectById((long) individual.getPropellerId());

        // 验证组件是否匹配当前水域要求
        return isWaterAreaMatch(powerUnit.getApplicableWaterArea(), waterArea) &&
                isWaterAreaMatch(gearbox.getApplicableWaterArea(), waterArea) &&
                isWaterAreaMatch(grankShaft.getApplicableWaterArea(), waterArea) &&
                isWaterAreaMatch(intermediateShaft.getApplicableWaterArea(), waterArea) &&
                isWaterAreaMatch(sternShaft.getApplicableWaterArea(), waterArea) &&
                isWaterAreaMatch(propeller.getApplicableWaterArea(), waterArea) &&
                isShipTonnageMatch(powerUnit.getApplicableShipTonnage(),targetApplicableShipTonnage);
    }
    /**
     * 验证个体是否符合指定的水域要求。（只有动力单元的情况）
     *
     * @param individual 个体
     * @param waterArea 当前水域
     * @return 是否符合水域要求
     */
    private boolean isValidForWaterAreaOnly(Individual individual, String waterArea,String targetApplicableShipTonnage) {
        // 获取个体的组件
        Powerunit powerUnit = powerUnitMapper.findById((long) individual.getEngineId());

        // 验证组件是否匹配当前水域要求
        return isWaterAreaMatch(powerUnit.getApplicableWaterArea(), waterArea) &&
                isShipTonnageMatch(powerUnit.getApplicableShipTonnage(),targetApplicableShipTonnage);
    }

    /**
     * 检查组件的适用水域是否包含当前水域。
     *
     * @param applicableWaterArea 组件的适用水域字段，例如 "沿海,远洋"
     * @param waterArea 当前水域，例如 "沿海"
     * @return 是否包含当前水域
     */
    private boolean isWaterAreaMatch(String applicableWaterArea, String waterArea) {
        if (applicableWaterArea == null || waterArea == null) {
            return false; // 如果任一为空，则不匹配
        }
        // 按分隔符（例如 "，" 或 ","）拆分水域列表，并检查是否包含目标水域
        String[] areas = applicableWaterArea.split("[,，、]");
        for (String area : areas) {
            if (area.trim().equals(waterArea.trim())) {
                return true;
            }
        }
        return false; // 不包含目标水域
    }
    /**
     * 判断船型是否匹配
     */
    private boolean isShipTypeMatch(String powerUnitShipType, String targetShipType) {
        if (powerUnitShipType == null || targetShipType == null) {
            return false; // 如果任一为空，则不匹配
        }
        // 按分隔符（例如 "，" 或 ","）拆分船型列表，并检查是否包含目标船型
        String[] areas = powerUnitShipType.split("[,，、]");
        for (String area : areas) {
            if (area.trim().equals(targetShipType.trim())) {
                return true;
            }
        }
        return false; // 不包含目标船型
    }
    /**
     * 判断船型吨位是否匹配（支持多个船型吨位）
     *
     * @param applicableShipTonnage 组件适用的船型吨位（格式为 "大型船舶, 中型船舶, 小型船舶"）
     * @param targetShipTonnage     目标船型吨位（格式为 "大"、"中"、"小"）
     * @return 是否匹配
     */
    private boolean isShipTonnageMatch(String applicableShipTonnage, String targetShipTonnage) {
        if (applicableShipTonnage == null || targetShipTonnage == null) {
            return false; // 如果任一为空，则不匹配
        }
        String substring = applicableShipTonnage.substring(0, 1);
        // 按分隔符（例如 "，" 或 ","）拆分目标船型吨位列表，并检查是否包含目标船型吨位
        String[] tonnages = targetShipTonnage.split("[,，、]");
        for (String tonnage : tonnages) {
            if (tonnage.trim().equalsIgnoreCase(substring)) {
                return true; // 包含目标船型吨位
            }
        }
        return false; // 不包含目标船型吨位
    }


    /**
     * 构造 NSGA2ResultVO 对象的方法，支持使用缓存减少数据库查询次数。
     *
     * @param id                  组合 ID
     * @param economicValue       经济性评估值
     * @param emissionValue       排放评估值
     * @param safetyValue         安全性评估值
     * @param fuelAvailabilityValue 燃料可得性评估值
     * @param technologyMaturityValue 技术成熟度评估值
     * @return 构建好的 NSGA2ResultVO 对象
     */
    private NSGA2ResultVO createNSGA2ResultVO(String id, double economicValue, double emissionValue,
                                              double safetyValue, double fuelAvailabilityValue,
                                              double technologyMaturityValue) {
        // 提取各个组件的 ID
        String[] components = id.split("-");
        Long powerUnitId = Long.parseLong(components[0].substring(2)); // 去掉 "PU" 前缀
        Long gearboxId = Long.parseLong(components[1].substring(2));   // 去掉 "GB" 前缀
        Long propellerId = Long.parseLong(components[2].substring(2)); // 去掉 "PR" 前缀
        Long grankShaftId = Long.parseLong(components[3].substring(2)); // 去掉 "GS" 前缀
        Long intermediateShaftId = Long.parseLong(components[4].substring(2)); // 去掉 "IS" 前缀
        Long sternShaftId = Long.parseLong(components[5].substring(2)); // 去掉 "SS" 前缀

        // 查询各组件对象
        Powerunit powerUnit = powerUnitMapper.findById(powerUnitId);
        GearboxNew gearboxNew = gearboxNewMapper.selectById(gearboxId);
        PropellerNew propellerNew = propellerNewMapper.selectById(propellerId);
        GrankShaft grankShaft = grankShaftMapper.selectById(grankShaftId);
        IntermediateShaft intermediateShaft = intermediateShaftMapper.selectById(intermediateShaftId);
        SternShaft sternShaft = sternShaftMapper.selectById(sternShaftId);

        // 创建 NSGA2ResultVO 对象
        NSGA2ResultVO resultVO = new NSGA2ResultVO();
        resultVO.setId(id);
        resultVO.setEconomicValue(economicValue);
        resultVO.setEmissionValue(emissionValue);
        resultVO.setSafetyValue(safetyValue);
        resultVO.setFuelAvailabilityValue(fuelAvailabilityValue);
        resultVO.setTechnologyMaturityValue(technologyMaturityValue);
        resultVO.setPowerUnitModel(powerUnit.getModel());
        resultVO.setGearboxModel(gearboxNew.getModel());
        resultVO.setPropellerModel(propellerNew.getModel());
        resultVO.setGrankShaftModel(grankShaft.getModel());
        resultVO.setIntermediateShaftModel(intermediateShaft.getModel());
        resultVO.setSternShaftModel(sternShaft.getTailShaftModel());
        resultVO.setModel(powerUnit.getModel());
        resultVO.setRatedPower(powerUnit.getRatedPower());
        resultVO.setPropulsionType(propellerNew.getPropulsionType());
        // 设置 PowerType 和 FuelType
        resultVO.setPowerType(powerUnit.getPowerSystem());
        resultVO.setFuelType(powerUnit.getFuelType());
        return resultVO;
    }
    /**
     * 构造 NSGA2ResultVO 对象的方法，支持使用缓存减少数据库查询次数。
     *
     * @param id                  组合 ID
     * @param economicValue       经济性评估值
     * @param emissionValue       排放评估值
     * @param safetyValue         安全性评估值
     * @param fuelAvailabilityValue 燃料可得性评估值
     * @param technologyMaturityValue 技术成熟度评估值
     * @return 构建好的 NSGA2ResultVO 对象
     */
    private NSGA2ResultVO createNSGA2ResultVOByPowerunit(String id, double economicValue, double emissionValue,
                                              double safetyValue, double fuelAvailabilityValue,
                                              double technologyMaturityValue) {
        // 提取各个组件的 ID
        String[] components = id.split("-");
        Long powerUnitId = Long.parseLong(components[0].substring(2)); // 去掉 "PU" 前缀

        // 查询各组件对象
        Powerunit powerUnit = powerUnitMapper.findById(powerUnitId);

        // 创建 NSGA2ResultVO 对象
        NSGA2ResultVO resultVO = new NSGA2ResultVO();
        resultVO.setId(id);
        resultVO.setEconomicValue(economicValue);
        resultVO.setEmissionValue(emissionValue);
        resultVO.setSafetyValue(safetyValue);
        resultVO.setFuelAvailabilityValue(fuelAvailabilityValue);
        resultVO.setTechnologyMaturityValue(technologyMaturityValue);
        resultVO.setPowerUnitModel(powerUnit.getModel());
        resultVO.setModel(powerUnit.getModel());
        resultVO.setRatedPower(powerUnit.getRatedPower());
        // 设置 PowerType 和 FuelType
        resultVO.setPowerType(powerUnit.getPowerType());
        resultVO.setPowerSystem(powerUnit.getPowerSystem());
        resultVO.setFuelType(powerUnit.getFuelType());
        return resultVO;
    }
    /**
     * 检查给定的 Powerunit功率是否满足给定的水域和航速等级的要求。
     *
     * @param powerUnit           给定的 Powerunit 对象
     * @param waterArea           给定的水域
     * @param speedLevel          给定的航速等级
     * @param deadWeightTonnage   给定的 deadWeightTonnage
     * @param shipTonnage         给定的 shipTonnage
     * @return 如果 Powerunit 满足要求，则返回 true；否则返回 false。
     */
    private boolean checkPowerRequirement(Powerunit powerUnit,
                                          String waterArea,
                                          String speedLevel,
                                          double deadWeightTonnage,
                                          double shipTonnage) {
        // 1. 确定航速中值
        double speedKnots = switch(waterArea) {
            case "内河" -> switch(speedLevel) {
                case "低速" -> 6;  // (4+8)/2
                case "中速" -> 10; // (8+12)/2
                case "高速" -> 14; // (12+16)/2
                default -> throw new IllegalArgumentException("内河无效航速等级");
            };
            case "沿海" -> switch(speedLevel) {
                case "低速" -> 8;   // (6+10)/2
                case "中速" -> 12.5; // (10+15)/2
                case "高速" -> 17.5; // (15+20)/2
                default -> throw new IllegalArgumentException("沿海无效航速等级");
            };
            case "远洋" -> switch(speedLevel) {
                case "低速" -> 10;  // (8+12)/2
                case "中速" -> 15;  // (12+18)/2
                case "高速" -> 21.5;// (18+25)/2
                default -> throw new IllegalArgumentException("远洋无效航速等级");
            };
            default -> throw new IllegalArgumentException("未知水域类型");
        };
        // 2. 计算最小功率
        double displacement = deadWeightTonnage + shipTonnage;
        double minRequiredPower = (Math.pow(speedKnots, 3) * Math.sqrt(displacement)) / 1000 * 1.2;
        // 3. 验证功率
        return powerUnit.getRatedPower() >= minRequiredPower;
    }
}
