package com.wslab.applicabilityevaluation.util;
import com.wslab.applicabilityevaluation.mapper.*;
import com.wslab.applicabilityevaluation.model.dto.Individual;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.service.EconomicEvaluationService;
import com.wslab.applicabilityevaluation.service.EmissionEvaluationService;
import com.wslab.applicabilityevaluation.service.SafetyEvaluationService;
import com.wslab.applicabilityevaluation.service.FuelAvailabilityEvaluationService;
import com.wslab.applicabilityevaluation.service.TechnologyMaturityEvaluationService;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.Semaphore;
import java.util.stream.Collectors;

/**
 * NSGA-II算法工具类，用于多目标优化。
 */
@Slf4j
@Component
public class NSGA2Algorithm {

    private static final Logger logger = LoggerFactory.getLogger(NSGA2Algorithm.class);
    private static final int POPULATION_SIZE = 100;
    private static final int MAX_GENERATIONS = 20;
    private static final double CROSSOVER_RATE = 0.9;
    private static final double MUTATION_RATE = 0.1;

    private final EconomicEvaluationService economicService;
    private final EmissionEvaluationService emissionService;
    private final SafetyEvaluationService safetyService;
    private final FuelAvailabilityEvaluationService fuelAvailabilityService;
    private final TechnologyMaturityEvaluationService technologyMaturityService;

    private final PowerUnitMapper powerUnitMapper;

    private final GearboxNewMapper gearboxNewMapper;

    private final PropellerNewMapper propellerNewMapper;

    private final GrankShaftMapper grankShaftMapper;

    private final IntermediateShaftMapper intermediateShaftMapper;

    private final SternShaftMapper sternShaftMapper;

    // 通过构造函数注入所有依赖项
    @Autowired
    public NSGA2Algorithm(EconomicEvaluationService economicService,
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
        this.powerUnitMapper = powerUnitMapper;
        this.gearboxNewMapper = gearboxNewMapper;
        this.propellerNewMapper = propellerNewMapper;
        this.grankShaftMapper = grankShaftMapper;
        this.intermediateShaftMapper = intermediateShaftMapper;
        this.sternShaftMapper = sternShaftMapper;
    }
    // 通过构造函数注入依赖项
    public NSGA2Algorithm(EconomicEvaluationService economicService,
                          EmissionEvaluationService emissionService,
                          SafetyEvaluationService safetyService,
                          FuelAvailabilityEvaluationService fuelAvailabilityService,
                          TechnologyMaturityEvaluationService technologyMaturityService,
                          PowerUnitMapper powerUnitMapper) { // 只传入 powerUnitMapper
        this.economicService = economicService;
        this.emissionService = emissionService;
        this.safetyService = safetyService;
        this.fuelAvailabilityService = fuelAvailabilityService;
        this.technologyMaturityService = technologyMaturityService;
        this.powerUnitMapper = powerUnitMapper;
        this.gearboxNewMapper = null; // 显式初始化为 null
        this.propellerNewMapper = null; // 显式初始化为 null
        this.grankShaftMapper = null; // 显式初始化为 null
        this.intermediateShaftMapper = null; // 显式初始化为 null
        this.sternShaftMapper = null; // 显式初始化为 null
    }

    /**
     * 运行NSGA-II算法，进行五大指标的多目标优化。
     * @return 返回优化后的个体列表，代表帕累托最优解集。
     */
    public  List<Individual> runNSGA2() {
        // 提前加载所有 ID 列表
        List<Integer> engineIds = powerUnitMapper.getAllIds();
        List<Integer> gearboxIds = gearboxNewMapper.selectList(null).stream().map(GearboxNew::getId).collect(Collectors.toList());
        List<Integer> propellerIds = propellerNewMapper.selectList(null).stream().map(PropellerNew::getId).collect(Collectors.toList());
        List<Integer> grankShaftIds = grankShaftMapper.selectList(null).stream().map(GrankShaft::getId).collect(Collectors.toList());
        List<Integer> intermediateShaftIds = intermediateShaftMapper.selectList(null).stream().map(IntermediateShaft::getId).collect(Collectors.toList());
        List<Integer> sternShaftIds = sternShaftMapper.selectList(null).stream().map(SternShaft::getId).collect(Collectors.toList());
        // 初始化种群
        List<Individual> population = initializePopulation(POPULATION_SIZE, engineIds, gearboxIds, grankShaftIds, intermediateShaftIds, sternShaftIds, propellerIds);
        // 初始化 FitnessEvaluator
        FitnessEvaluator fitnessEvaluator = new FitnessEvaluator(
                economicService, emissionService, safetyService, fuelAvailabilityService,
                technologyMaturityService, powerUnitMapper, gearboxNewMapper, propellerNewMapper,
                grankShaftMapper, intermediateShaftMapper, sternShaftMapper
        );
        // 调用 Crossover 的 initializeIds 方法，预加载所有需要的 ID 数据
        Crossover.initializeIds(powerUnitMapper, gearboxNewMapper, propellerNewMapper, grankShaftMapper, intermediateShaftMapper, sternShaftMapper);
        // 调用 Mutation 的 initializeIds 方法，预加载所有需要的 ID 数据
        Mutation.initializeIds(powerUnitMapper, gearboxNewMapper, propellerNewMapper, grankShaftMapper, intermediateShaftMapper, sternShaftMapper);
        // 创建线程池
        ExecutorService executorService = Executors.newFixedThreadPool(Runtime.getRuntime().availableProcessors());
        // NSGA-II 主循环
        for (int generation = 0; generation < MAX_GENERATIONS; generation++) {
            List<Individual> offspringPopulation = new ArrayList<>();

            // 生成子代
            while (offspringPopulation.size() < POPULATION_SIZE) {
                Individual parent1 = selectParent(population);
                Individual parent2 = selectParent(population);
                Individual[] offspring = Crossover.sbxCrossover(parent1, parent2, CROSSOVER_RATE);
                //变异
                for (Individual child : offspring) {
                    Mutation.polynomialMutation(child, MUTATION_RATE);
                    offspringPopulation.add(child);
                }
            }

            // 合并父代和子代
            List<Individual> combinedPopulation = new ArrayList<>(population);
            combinedPopulation.addAll(offspringPopulation);
            // 使用线程池并行处理适应度评估
            try {
                Semaphore semaphore = new Semaphore(Runtime.getRuntime().availableProcessors());
                List<Future<?>> futures = new ArrayList<>();
                for (Individual individual : combinedPopulation) {
                    semaphore.acquire(); // 控制并发数量
                    Future<?> future = executorService.submit(() -> {
                        try {
                            double[] fitness = fitnessEvaluator.evaluate(individual);
                            individual.setFitness(fitness);
                        } finally {
                            semaphore.release(); // 释放信号量
                        }
                    });
                    futures.add(future);
                }

                // 等待所有任务完成
                for (Future<?> future : futures) {
                    future.get(); // 阻塞等待任务完成
                }
            } catch (Exception e) {
                log.error("Error occurred during fitness evaluation.", e);
            }

            log.info("第{}代评估适应度计算完成", generation);
            log.debug("第{}代种群个体内容如下：", generation);
            for (Individual individual : combinedPopulation) {
                log.debug(individual.toString()); // 使用 Individual 类的 `toString` 方法打印个体内容
            }
            // 评估适应度（五大指标）
            //for (Individual individual : combinedPopulation) {
            //    double[] fitness = new FitnessEvaluator(
            //            economicService,
            //            emissionService,
            //            safetyService,
            //            fuelAvailabilityService,
            //            technologyMaturityService,
            //            powerUnitMapper,
            //            gearboxNewMapper,
            //            propellerNewMapper,
            //            grankShaftMapper,
            //            intermediateShaftMapper,
            //            sternShaftMapper
            //    ).evaluate(individual);
            //    individual.setFitness(fitness);
            //}
            // 非支配排序，计算拥挤距离
            List<List<Individual>> fronts = NSGA2Utils.nonDominatedSorting(combinedPopulation);

            List<Individual> newPopulation = new ArrayList<>();
            // 构建新一代种群
            for (List<Individual> front : fronts) {
                if (newPopulation.size() + front.size() <= POPULATION_SIZE) {
                    newPopulation.addAll(front);
                } else {
                    double[] crowdingDistances = NSGA2Utils.calculateCrowdingDistance(front);
                    List<Individual> sortedFront = new ArrayList<>(front);
                    sortedFront.sort((o1, o2) -> Double.compare(
                            crowdingDistances[front.indexOf(o2)], crowdingDistances[front.indexOf(o1)]));
                    newPopulation.addAll(sortedFront.subList(0, POPULATION_SIZE - newPopulation.size()));
                    break;
                }
            }
            population = newPopulation; // 更新种群
        }
        return population; // 返回最优解集
    }
    /**
     * 从数据库中获取ID列表，并使用这些ID随机初始化种群。
     * @param populationSize 种群大小
     * @return 初始化后的种群列表
     */
    private List<Individual> initializePopulation(int populationSize, List<Integer> engineIds, List<Integer> gearboxIds, List<Integer> grankShaftIds, List<Integer> intermediateShaftIds, List<Integer> sternShaftIds, List<Integer> propellerIds)
    {
        List<Individual> population = new ArrayList<>();
        Random rand = new Random();
        // 随机初始化种群
        for (int i = 0; i < populationSize; i++) {
            try {
                // 随机选择各组件的ID，并确保 ID 不为 0
                int engineId = getRandomNonZeroId(engineIds, rand);
                int gearboxId = getRandomNonZeroId(gearboxIds, rand);
                int propellerId = getRandomNonZeroId(propellerIds, rand);
                int grankShaftId = getRandomNonZeroId(grankShaftIds, rand);
                int intermediateShaftId = getRandomNonZeroId(intermediateShaftIds, rand);
                int sternShaftId = getRandomNonZeroId(sternShaftIds, rand);

                // 创建新的个体
                Individual individual = new Individual(engineId, gearboxId,grankShaftId ,intermediateShaftId, sternShaftId ,propellerId);

                // 添加生成的个体到种群
                population.add(individual);

            } catch (IndexOutOfBoundsException e) {
                logger.error("Error while generating individual: Index out of bounds", e);
                i--; // 重试当前个体生成
            } catch (Exception e) {
                logger.error("Error while generating individual: Unexpected error", e);
                throw new RuntimeException("Failed to generate individual", e);
            }
        }

        logger.info("Initial population size: " + population.size());
        return population;
    }

    /**
     * 运行NSGA-II算法，进行五大指标的多目标优化。
     * @return 返回优化后的个体列表，代表帕累托最优解集。
     */
    public List<Individual> runNSGA2Single() {
        // 提前加载所有 ID 列表（只加载 engineIds）
        List<Integer> engineIds = powerUnitMapper.getAllIds();

        // 初始化种群（只使用 engineIds）
        List<Individual> population = initializePopulation(POPULATION_SIZE, engineIds);

        // 初始化 FitnessEvaluator（只传入 powerUnitMapper）
        FitnessEvaluator fitnessEvaluator = new FitnessEvaluator(
                economicService, emissionService, safetyService, fuelAvailabilityService,
                technologyMaturityService, powerUnitMapper
        );

        // 调用 Crossover 的 initializeIds 方法，预加载所有需要的 ID 数据（只传入 powerUnitMapper）
        Crossover.initializeId(powerUnitMapper);

        // 调用 Mutation 的 initializeIds 方法，预加载所有需要的 ID 数据（只传入 powerUnitMapper）
        Mutation.initializeId(powerUnitMapper);

        // NSGA-II 主循环
        for (int generation = 0; generation < MAX_GENERATIONS; generation++) {
            List<Individual> offspringPopulation = new ArrayList<>();

            // 生成子代
            while (offspringPopulation.size() < POPULATION_SIZE) {
                Individual parent1 = selectParent(population);
                Individual parent2 = selectParent(population);
                Individual[] offspring = Crossover.sbxCrossoverWithEngineOnly(parent1, parent2, CROSSOVER_RATE);
                // 变异
                for (Individual child : offspring) {
                    Mutation.polynomialMutationForEngineOnly(child, MUTATION_RATE);
                    offspringPopulation.add(child);
                }
            }

            // 合并父代和子代
            List<Individual> combinedPopulation = new ArrayList<>(population);
            combinedPopulation.addAll(offspringPopulation);

            // 顺序处理适应度评估
            for (Individual individual : combinedPopulation) {
                try {
                    double[] fitness = fitnessEvaluator.evaluateForEngineOnly(individual);
                    individual.setFitness(fitness);
                } catch (Exception e) {
                    log.error("Error occurred during fitness evaluation for individual: {}", individual, e);
                }
            }

            log.info("第{}代评估适应度计算完成", generation);
            log.debug("第{}代种群个体内容如下：", generation);
            for (Individual individual : combinedPopulation) {
                log.debug(individual.toString()); // 使用 Individual 类的 `toString` 方法打印个体内容
            }

            // 非支配排序，计算拥挤距离
            List<List<Individual>> fronts = NSGA2Utils.nonDominatedSorting(combinedPopulation);

            List<Individual> newPopulation = new ArrayList<>();
            // 构建新一代种群
            for (List<Individual> front : fronts) {
                if (newPopulation.size() + front.size() <= POPULATION_SIZE) {
                    newPopulation.addAll(front);
                } else {
                    double[] crowdingDistances = NSGA2Utils.calculateCrowdingDistance(front);
                    List<Individual> sortedFront = new ArrayList<>(front);
                    sortedFront.sort((o1, o2) -> Double.compare(
                            crowdingDistances[front.indexOf(o2)], crowdingDistances[front.indexOf(o1)]));
                    newPopulation.addAll(sortedFront.subList(0, POPULATION_SIZE - newPopulation.size()));
                    break;
                }
            }
            population = newPopulation; // 更新种群
        }
        return population; // 返回最优解集
    }

    /**
     * 从数据库中获取ID列表，并使用这些ID随机初始化种群。
     * @param populationSize 种群大小
     * @param engineIds 动力装置ID列表
     * @return 初始化后的种群列表
     */
    private List<Individual> initializePopulation(int populationSize, List<Integer> engineIds) {
        List<Individual> population = new ArrayList<>();
        Random rand = new Random();

        // 随机初始化种群
        for (int i = 0; i < populationSize; i++) {
            try {
                // 随机选择发动机ID，并确保 ID 不为 0
                int engineId = getRandomNonZeroId(engineIds, rand);

                // 创建新的个体（只使用 engineId）
                Individual individual = new Individual(engineId);

                // 添加生成的个体到种群
                population.add(individual);

            } catch (IndexOutOfBoundsException e) {
                logger.error("Error while generating individual: Index out of bounds", e);
                i--; // 重试当前个体生成
            } catch (Exception e) {
                logger.error("Error while generating individual: Unexpected error", e);
                throw new RuntimeException("Failed to generate individual", e);
            }
        }

        logger.info("Initial population size: " + population.size());
        return population;
    }

    /**
     * 获取随机的非零ID值。
     * @param idList 可用ID列表
     * @param rand 随机生成器
     * @return 随机选出的非零ID
     */
    private int getRandomNonZeroId(List<Integer> idList, Random rand) {
        int randomId;
        do {
            randomId = idList.get(rand.nextInt(idList.size()));
        } while (randomId == 0); // 确保不返回 0
        return randomId;
    }

    // 随机选择父代个体
    private  Individual selectParent(List<Individual> population) {
        Random rand = new Random();
        return population.get(rand.nextInt(population.size()));
    }
}
