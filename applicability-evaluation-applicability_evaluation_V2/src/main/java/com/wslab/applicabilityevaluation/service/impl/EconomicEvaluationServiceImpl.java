package com.wslab.applicabilityevaluation.service.impl;

import com.wslab.applicabilityevaluation.mapper.InlandRiverSegmentMapper;
import com.wslab.applicabilityevaluation.mapper.ParameterMapper;
import com.wslab.applicabilityevaluation.mapper.FuelMapper;
import com.wslab.applicabilityevaluation.model.po.*;
import com.wslab.applicabilityevaluation.service.EconomicEvaluationService;
import com.wslab.applicabilityevaluation.util.CalculationUtils;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.text.DecimalFormat;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 经济性评估服务实现类，负责根据设备组合计算经济性指标。
 */
@Service
@Slf4j
public class EconomicEvaluationServiceImpl implements EconomicEvaluationService {
    // ========================= 1. 静态常量（全量标注单位，避免歧义） =========================
    /**
     * 燃料体积能量密度（VED）：单位 kJ/L
     * - 电池类无传统燃料，VED=0（无需计算燃料体积）
     */
    private static final Map<String, Double> FUEL_VED_MAP = Map.ofEntries(
            Map.entry("柴油", 42000.0), Map.entry("低硫油", 42000.0), Map.entry("高硫油", 42000.0),
            Map.entry("LNG", 40000.0), Map.entry("甲醇", 22000.0), Map.entry("绿色甲醇", 22000.0),
            Map.entry("灰色甲醇", 22000.0), Map.entry("生物甲醇", 22000.0), Map.entry("氨", 30000.0),
            Map.entry("氢", 12000.0), Map.entry("蓝氢", 12000.0), Map.entry("生物柴油", 40000.0),
            Map.entry("电力柴油混动", 42000.0), Map.entry("液化天然气柴油混动", 40000.0),
            Map.entry("氢燃料电池电力混动", 12000.0), Map.entry("LNG和柴油", 40000.0),
            Map.entry("柴油和LNG和电力", 40000.0), Map.entry("氨和柴油", 30000.0),
            Map.entry("磷酸铁锂电池", 0.0), Map.entry("三元锂电池", 0.0),
            Map.entry("钛酸锂电池", 0.0), Map.entry("锰酸锂电池", 0.0)
    );

    /**
     * 燃料系统体积系数（K）：无单位（系统体积=燃料净体积×K）
     * - 含储罐、管路、冗余空间，电池类按电池组体积冗余计算
     */
    private static final Map<String, Double> FUEL_SYSTEM_K_MAP = Map.ofEntries(
            Map.entry("柴油", 1.0), Map.entry("低硫油", 1.0), Map.entry("高硫油", 1.0),
            Map.entry("LNG", 1.3), Map.entry("甲醇", 1.1), Map.entry("绿色甲醇", 1.1),
            Map.entry("灰色甲醇", 1.1), Map.entry("生物甲醇", 1.1), Map.entry("氨", 1.25),
            Map.entry("氢", 1.5), Map.entry("蓝氢", 1.5), Map.entry("生物柴油", 1.05),
            Map.entry("电力柴油混动", 1.1), Map.entry("液化天然气柴油混动", 1.4),
            Map.entry("氢燃料电池电力混动", 1.6), Map.entry("LNG和柴油", 1.4),
            Map.entry("柴油和LNG和电力", 1.4), Map.entry("氨和柴油", 1.35),
            Map.entry("磷酸铁锂电池", 1.2), Map.entry("三元锂电池", 1.2),
            Map.entry("钛酸锂电池", 1.3), Map.entry("锰酸锂电池", 1.25)
    );

    /**
     * ECA区域罚款：单位 元/kWh
     * - 基于燃料排放强度设定，电池类零排放=0
     */
    private static final Map<String, Double> ECA_PENALTY_MAP = Map.ofEntries(
            Map.entry("高硫油", 0.1), Map.entry("柴油", 0.05), Map.entry("低硫油", 0.03),
            Map.entry("LNG", 0.005), Map.entry("甲醇", 0.008), Map.entry("绿色甲醇", 0.003),
            Map.entry("灰色甲醇", 0.006), Map.entry("生物甲醇", 0.004), Map.entry("氨", 0.005),
            Map.entry("氢", 0.002), Map.entry("蓝氢", 0.002), Map.entry("生物柴油", 0.01),
            Map.entry("电力柴油混动", 0.04), Map.entry("液化天然气柴油混动", 0.004),
            Map.entry("氢燃料电池电力混动", 0.001), Map.entry("LNG和柴油", 0.004),
            Map.entry("柴油和LNG和电力", 0.003), Map.entry("氨和柴油", 0.004),
            Map.entry("磷酸铁锂电池", 0.0), Map.entry("三元锂电池", 0.0),
            Map.entry("钛酸锂电池", 0.0), Map.entry("锰酸锂电池", 0.0)
    );

    /**
     * 港口排放费：单位 元/吨燃料
     * - 按燃料碳排放量收取，电池类无燃料=0
     */
    private static final Map<String, Double> PORT_EMISSION_FEE_MAP = Map.ofEntries(
            Map.entry("高硫油", 80.0), Map.entry("柴油", 50.0), Map.entry("低硫油", 30.0),
            Map.entry("LNG", 10.0), Map.entry("甲醇", 15.0), Map.entry("绿色甲醇", 8.0),
            Map.entry("灰色甲醇", 12.0), Map.entry("生物甲醇", 10.0), Map.entry("氨", 8.0),
            Map.entry("氢", 5.0), Map.entry("蓝氢", 5.0), Map.entry("生物柴油", 15.0),
            Map.entry("电力柴油混动", 35.0), Map.entry("液化天然气柴油混动", 7.0),
            Map.entry("氢燃料电池电力混动", 3.0), Map.entry("LNG和柴油", 7.0),
            Map.entry("柴油和LNG和电力", 6.0), Map.entry("氨和柴油", 6.0),
            Map.entry("磷酸铁锂电池", 0.0), Map.entry("三元锂电池", 0.0),
            Map.entry("钛酸锂电池", 0.0), Map.entry("锰酸锂电池", 0.0)
    );

    /**
     * 绿色燃料年补贴：单位 元/年
     * - 政府环保补贴，化石燃料无补贴=0
     */
    private static final Map<String, Double> GREEN_FUEL_ANNUAL_SUBSIDY = Map.ofEntries(
            Map.entry("柴油", 0.0), Map.entry("低硫油", 0.0), Map.entry("高硫油", 0.0),
            Map.entry("LNG", 350000.0), Map.entry("甲醇", 280000.0), Map.entry("绿色甲醇", 420000.0),
            Map.entry("灰色甲醇", 140000.0), Map.entry("生物甲醇", 350000.0), Map.entry("氨", 560000.0),
            Map.entry("氢", 840000.0), Map.entry("蓝氢", 840000.0), Map.entry("生物柴油", 210000.0),
            Map.entry("电力柴油混动", 140000.0), Map.entry("液化天然气柴油混动", 420000.0),
            Map.entry("氢燃料电池电力混动", 700000.0), Map.entry("LNG和柴油", 420000.0),
            Map.entry("柴油和LNG和电力", 490000.0), Map.entry("氨和柴油", 560000.0),
            Map.entry("磷酸铁锂电池", 630000.0), Map.entry("三元锂电池", 560000.0),
            Map.entry("钛酸锂电池", 560000.0), Map.entry("锰酸锂电池", 490000.0)
    );

    // ========================= 2. 通用固定参数（单位明确，避免模糊） =========================
    private static final DecimalFormat DF = new DecimalFormat("#.##");
    private static final double LOAD_FACTOR = 0.8; // 发动机负载系数（无单位，0~1）
    private static final double AVG_LOAD_RATE = 0.85; // 船舶平均载运率（无单位，0~1）
    private static final double EXCHANGE_RATE = 7.0; // 汇率：1美元=7人民币（无单位）
    private static final double BASE_SUBSIDY_PER_TON = 300.0; // 报废补贴单价：元/吨（船型吨位）
    /**
     * 船舶总舱容（TCV）：单位 m³
     * - 按船吨位分级，对应不同船舶的货运舱容上限
     */
    private static final Map<String, Double> SHIP_TCV_MAP = Map.of(
            "大型船舶", 5000.0, "中型船舶", 2000.0, "小型船舶", 800.0
    );

    private static final Logger logger = LoggerFactory.getLogger(EvaluationServiceImpl.class);
    // 常量定义：用于存储一些不变的静态数据，如平均价格和集装箱重量
    private static final double AVG_CONTAINER_PRICE = 2173; // 年平均集装箱价格，货物价值，非运费
    private static final double AVG_BULK_PRICE = 1825; // 年平均散货价格，货物价值，非运费
    private static final double AVG_LIQUID_CARGO_PRICE = 4409.56; // 年平均液货价格，货物价值，非运费
    private static final double AVG_TICKET_PRICE = 4876.4; // 年平均客票价格，货物价值，非运费
    private static final double BOX_WEIGHT = 30.5; // 每个集装箱的重量，货物价值，非运费
    private static final double CONTAINER_RATE_PER_TEU = 1200.0; // 元/TEU，集装箱运费率
    private static final double BULK_CARRIER_RATE_PER_TON = 60.0; // 元/吨，散货船运费率
    private static final double TANKER_RATE_PERCENTAGE = 0.12; // 12%货值，油船运费率
    private static final double PASSENGER_BASE_FARE = 800.0; // 元/人，客票基础费用

    private final ParameterMapper parameterMapper;// 注入ParameterMapper，用于访问参数数据库

    private final FuelMapper fuelMapper;  // 注入FuelMapper，用于访问燃料数据库

    private final InlandRiverSegmentMapper inlandRiverSegmentMapper; // 注入InlandRiverSegmentMapper，用于访问内河水域表

    public EconomicEvaluationServiceImpl(FuelMapper fuelMapper, ParameterMapper parameterMapper, InlandRiverSegmentMapper inlandRiverSegmentMapper) {
        this.fuelMapper = fuelMapper;
        this.parameterMapper = parameterMapper;
        this.inlandRiverSegmentMapper = inlandRiverSegmentMapper;
    }
    /**
     * 计算经济性指标，基于不同的设备组合。
     * @param powerUnit 动力单元
     * @param gearboxNew 新齿轮箱
     * @param propellerNew 新螺旋桨
     * @param grankShaft 曲轴
     * @param intermediateShaft 中间轴
     * @param sternShaft 尾轴
     * @return 计算后的经济性值
     */
    @Override
    public double calculateEconomic(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew,
                                    GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft) {
        // 获取Parameter对象
        Parameters parameter = parameterMapper.findById(1L);  // 假设我们从数据库获取第一个Parameter记录
        String shipType = parameter.getShipType();  // 从Parameter对象中获取船型
        // 1. 计算预估总收入，根据不同的船型调用相应的计算方法
        double estimatedTotalIncome = 1000000 * calculateEstimatedTotalIncome(shipType, powerUnit, parameter);
        // 2. 计算船舶报废收益
        double retirementAllowance = calculateRetirementAllowance(powerUnit, parameter);
        // 计算船舶报废收益，考虑动力单元的折扣率，主辅机计算两次
        double shipScrappingRevenue = (2 * powerUnit.getPrice() * powerUnit.getDiscountRate()) +
                retirementAllowance;
        // 3. 计算动力消耗总成本
        // 计算船速 (V)
        CalculationUtils calculationUtils = new CalculationUtils();
        double shipSpeed = calculationUtils.calculateShipSpeed(powerUnit, parameter);
        // 计算总行驶里程数
        double totalMileage = shipSpeed * powerUnit.getServiceLife() * 365 * 24;
        // 计算每公里燃料消耗量
        double fuelConsumptionPerKm = calculationUtils.calculateFuelConsumptionPerKm(powerUnit.getRatedPower(), powerUnit.getMinConsumption(), shipSpeed,parameter);
        // 从数据库中获取对应燃料的数据
        String fuelType = powerUnit.getFuelType();
        // 查找对应的燃料价格
        double fuelPrice = fuelMapper.findFuelByType(fuelType);
        // 计算燃料附加成本
        // 初始化燃料附加成本
        double fuelAdditionalCost = switch (fuelType) {
            case "高硫油" -> calculateScrubberCost(parameter); // 高硫油需考虑洗涤塔成本
            case "绿色甲醇" -> -calculateGreenMethanolSubsidy(fuelConsumptionPerKm, fuelPrice); // 环保补贴
            case "灰色甲醇" -> calculateCarbonEmissionCost(powerUnit, fuelConsumptionPerKm); // 碳排放成本
            case "低硫油" -> 0.0; // 无需额外成本
            default -> 0.0; // 其他燃料无附加成本
        };
        // 计算动力消耗总成本
        double totalFuelCost = totalMileage * fuelConsumptionPerKm * fuelPrice + fuelAdditionalCost;
        //double totalFuelCost = totalMileage * fuelConsumptionPerKm * fuelPrice ;
        // 4. 计算初始投资成本
        double initialInvestmentCost =  powerUnit.getPrice() +
                propellerNew.getPrice() + gearboxNew.getPrice() + grankShaft.getPrice() + intermediateShaft.getPrice() +sternShaft.getPrice();
        // 5. 计算运行维护成本
        double maintenanceCost =  calculateMaintenanceCost(powerUnit);
        // 返回计算的经济性指标值
        return estimatedTotalIncome + shipScrappingRevenue - totalFuelCost - initialInvestmentCost - maintenanceCost;
    }

    /**
     * 计算经济性指标，基于动力单元。
     * @param powerUnit 动力单元
     * @return 计算后的经济性值
     */
    @Override
    public double calculateEconomic(Powerunit powerUnit) {
        // 获取Parameter对象
        Parameters parameter = parameterMapper.findById(1L);  // 假设我们从数据库获取第一个Parameter记录
        String shipType = parameter.getShipType();  // 从Parameter对象中获取船型
        String waterArea = parameter.getWaterArea(); // waterArea="沿海"或"内河"

        // 1. 计算预估总收入，根据不同的船型调用相应的计算方法
        double estimatedTotalIncome = calculateEstimatedTotalIncome(shipType, powerUnit, parameter);

        // 2. 计算船舶报废收益
        double retirementAllowance = calculateRetirementAllowance(powerUnit, parameter);
        // 计算船舶报废收益，考虑动力单元的折扣率
        log.info("船舶动力装置报废收益指标汇总:动力单元ID: [PU{}] 动力装置折价率={} 动力装置价格={}元",
                powerUnit.getId(),
                DF.format(powerUnit.getDiscountRate()),
                DF.format(powerUnit.getPrice()));
        double shipScrappingRevenue =(2*powerUnit.getPrice() * powerUnit.getDiscountRate()) + retirementAllowance;

        // 3. 计算动力消耗总成本
        // 计算船速 (V)
        CalculationUtils calculationUtils = new CalculationUtils();
        double shipSpeed = calculationUtils.calculateShipSpeed(powerUnit, parameter);
        int segmentLength  = inlandRiverSegmentMapper.selectSegmentLengthBySegment(parameter.getSegment()); //获取航段长度
        String segmentName = parameter.getSegment(); // 例如 "大连-天津"
        List<String> ports = parsePortsFromSegment(segmentName);
        double sailingTime = segmentLength /shipSpeed; //每次运输的航行时间
        // 计算年运输次数，动态运营参数
        int operatingDaysPerYear = waterArea.equals("沿海") ? 300 : 350;
        int loadingUnloadingTime = waterArea.equals("沿海") ? 10 * 24 : 8 * 24;
        int transportTimes = (int) ((operatingDaysPerYear * 24) / (sailingTime + loadingUnloadingTime));
        // 计算总行驶里程数
        double totalMileage = transportTimes * powerUnit.getServiceLife() * segmentLength;
        // 计算每公里燃料消耗量
        double fuelConsumptionPerKm = calculationUtils.calculateFuelConsumptionPerKm(powerUnit.getRatedPower(), powerUnit.getMinConsumption(), shipSpeed,parameter);
        // 从数据库中获取对应燃料的数据
        String fuelType = powerUnit.getFuelType();
        // 查找对应的燃料价格
        double fuelPrice = fuelMapper.findFuelByType(fuelType);
        // 计算燃料附加成本
        double fuelAdditionalCost = switch (fuelType) {
            case "高硫油" -> parameter.getWaterArea().equals("沿海") ?
                    0.0 : calculateScrubberCost(parameter); // 环渤海禁用高硫油
            case "绿色甲醇" -> -calculateGreenMethanolSubsidy(fuelConsumptionPerKm, fuelPrice); // 环保补贴
            case "灰色甲醇" -> calculateCarbonEmissionCost(powerUnit, fuelConsumptionPerKm); // 碳排放成本
            case "低硫油" -> 0.0; // 无需额外成本
            case "LNG" -> parameter.getWaterArea().equals("沿海") ? -calculateLNGSubsidy(ports,powerUnit) : 0.0;
            default -> 0.0; // 其他燃料无附加成本
        };
        // 计算动力消耗总成本
        log.info("船舶动力消耗成本指标汇总:动力单元ID: [PU{}] 总行驶里程={}海里 每公里燃料消耗量={}吨 燃料单价={}元/吨 燃料附加成本={}元",
                powerUnit.getId(),
                DF.format(totalMileage),
                DF.format(fuelConsumptionPerKm),
                DF.format(fuelPrice),
                DF.format(fuelAdditionalCost));
        double totalFuelCost = totalMileage * fuelConsumptionPerKm * fuelPrice + fuelAdditionalCost;

        // 4. 计算初始投资成本（仅考虑动力单元）
        double initialInvestmentCost = powerUnit.getPrice();

        // 5. 计算运行维护成本（仅考虑动力单元）
        double maintenanceCost = calculateMaintenanceCostAddPoint(powerUnit,parameter);

        // 返回计算的经济性指标值
        log.info("经济性指标汇总:动力单元ID: [PU{}] 预估总收入={} 船舶报废收益={} 动力消耗成本={} 初始投资成本={} 运行维护成本={}",
                powerUnit.getId(),
                DF.format(estimatedTotalIncome), // 复用DecimalFormat
                DF.format(shipScrappingRevenue),
                DF.format(totalFuelCost),
                DF.format(initialInvestmentCost),
                DF.format(maintenanceCost));
        return estimatedTotalIncome + shipScrappingRevenue - totalFuelCost - initialInvestmentCost - maintenanceCost;
    }
    /**
     * 根据船型计算预估总收入
     *
     * @param shipType 船型
     * @param powerUnit 动力单元
     * @param parameter 参数对象
     * @return 预估总收入
     */
    private double calculateEstimatedTotalIncome(String shipType, Powerunit powerUnit, Parameters parameter) {
        return switch (shipType.toLowerCase()) {
            case "集装箱船" -> calculateContainerShipIncome(powerUnit, parameter);
            case "散货船" -> calculateBulkCarrierIncome(powerUnit, parameter);
            case "液货船" -> calculateTankerIncome(powerUnit, parameter);
            case "客船" -> calculatePassengerShipIncome(powerUnit);
            default -> throw new IllegalArgumentException("未知的船型: " + shipType);
        };
    }

    /**
     * 计算集装箱船的预估收入
     *
     * @param powerUnit 动力单元
     * @param parameter 参数对象
     * @return 预估总收入
     */
    private double calculateContainerShipIncome(Powerunit powerUnit, Parameters parameter) {
        double serviceLife = powerUnit.getServiceLife();  // 获取使用年限
        double boxCount = parameter.getDeadWeightTonnage() / BOX_WEIGHT;  // 计算箱数
        double transportTimes = 1536667 / parameter.getDeadWeightTonnage();  // 计算运输次数
        // 预估总收入 = 使用年限 * 年运输收入（运费率 * 箱数 * 运输次数）
        return serviceLife * (CONTAINER_RATE_PER_TEU * boxCount * transportTimes);  // 计算总收入
    }

    /**
     * 计算散货船的预估收入(煤炭)
     *
     * @param powerUnit 动力单元
     * @param parameter 参数对象
     * @return 预估总收入
     */
    private double calculateBulkCarrierIncome(Powerunit powerUnit, Parameters parameter) {
        //1.计算年运输次数 = 每年运营天数/每次运输的总时间
        int segmentLengthBySegment = inlandRiverSegmentMapper.selectSegmentLengthBySegment(parameter.getSegment()); //获取航段长度
        CalculationUtils calculationUtils = new CalculationUtils();
        double shipSpeed = calculationUtils.calculateShipSpeed(powerUnit, parameter); //计算船舶的航速
        double sailingTime = segmentLengthBySegment/shipSpeed; //每次运输的航行时间(h)
        // 2.计算年运输次数
        int operatingDaysPerYear = 300; // 每年运营天数
        int loadingUnloadingTime = 6 * 10; // 每次装卸货时间（小时）
        int portWaitingTime = 24; // 港口等待时间(小时)
        int transportTimes = (int) ((operatingDaysPerYear * 14) / (sailingTime + loadingUnloadingTime+portWaitingTime));
        // 3.计算货物吨数，该参数与船舶燃料可供性有关
        double cargoTonnage = calculationUtils.calculateCargoTonnage(powerUnit, parameter);
        // 4. 计算现值（贴现未来收入）
        double discountRate = 0.05; // 年贴现率5%
        double presentValueFactor = (1 - Math.pow(1 + discountRate, -powerUnit.getServiceLife())) / discountRate;
        log.info("预估总收入指标汇总:动力单元ID: [PU{}] 运费单价={}元/吨 货物吨数={}吨 运输次数={}次 使用年限={}年 贴现率={} 现值系数={}",
                powerUnit.getId(),
                DF.format(BULK_CARRIER_RATE_PER_TON), // 复用DecimalFormat
                DF.format(cargoTonnage),
                DF.format(transportTimes),
                DF.format(powerUnit.getServiceLife()),
                DF.format(discountRate),
                DF.format(presentValueFactor));
        // 预估总收入 = 贴现未来收入 * 年运输收入（运费率  * 货物吨数 * 运输次数）
        return presentValueFactor * (BULK_CARRIER_RATE_PER_TON * cargoTonnage * transportTimes);  // 计算总收入
    }

    /**
     * 计算液货船的预估收入(石油)
     *
     * @param powerUnit 动力单元
     * @param parameter 参数对象
     * @return 预估总收入
     */
    private double calculateTankerIncome(Powerunit powerUnit, Parameters parameter) {
        double serviceLife = powerUnit.getServiceLife();  // 获取使用年限
        double cargoTonnage = parameter.getDeadWeightTonnage();  // 获取货物吨数
        long annualTraffic = 3000000000L;  // 年运输量
        double transportTimes = annualTraffic / parameter.getDeadWeightTonnage();  // 计算运输次数
        return serviceLife * (TANKER_RATE_PERCENTAGE * cargoTonnage * transportTimes);  // 计算总收入
    }

    /**
     * 计算客船的预估收入
     *
     * @param powerUnit 动力单元
     * @return 预估总收入
     */
    private double calculatePassengerShipIncome(Powerunit powerUnit) {
        // 使用与客船相关的参数计算收入
        //邮轮30%、渡轮40%、夜航船20%、高速船10%
        double serviceLife = powerUnit.getServiceLife();  // 获取使用年限
        double passengerCount = 1500;  // 假设乘客数量，船型吨位和乘客数量相关
        double transportTimes = 7500000 / passengerCount;  // 计算运输次数
        // 预估总收入 = 使用年限 * 年运输收入（年平均票价 * 乘客数量 * 运输次数）
        return serviceLife * (PASSENGER_BASE_FARE * passengerCount * transportTimes);  // 计算总收入
    }

    /**
     * 计算船舶报废收益（收益 = 补贴单价 × 吨位 × 区域系数 × 船型系数 × 船龄系数 × 破损系数）
     *
     * @param powerUnit 动力单元
     * @param parameter 参数对象
     * @return 报废收益
     */
    private double calculateRetirementAllowance(Powerunit powerUnit, Parameters parameter) {
        // 参数提取
        String shipType = parameter.getShipType();  // 获取船型（散货船、集装箱船、客船等）
        String operationArea = parameter.getWaterArea();  // 获取操作区域（内河、沿海）
        double shipAge = powerUnit.getServiceLife();  // 获取船龄
        double grossTonnage = parameter.getShipTonnage();  // 获取总吨位

        // 1.补贴单价计算（可配置）
        double baseSubsidyPerTon = 300; // 补贴单价（元/吨，可配置）
        // 2. 获取区域系数
        double subsidyStandard = getSubsidyStandard(parameter, operationArea);
        // 3. 获取船舶类型系数
        double shipTypeCoefficient = getShipTypeCoefficient(shipType);
        // 4. 获取船龄系数
        double shipAgeCoefficient = getShipAgeCoefficient(shipAge, operationArea, shipType);
        // 5.沿海破损加速系数（建议值1.15-1.25）
        double coastalDamageFactor = operationArea.equals("沿海") ? 1.2 : 1.0;
        log.info("船舶吨位报废收益指标汇总:动力单元ID: [PU{}] 补贴单价={}元/吨 吨位={}吨 区域系数={} 船型系数={} 船龄系数={} 破损系数={}",
                powerUnit.getId(),
                DF.format(baseSubsidyPerTon),
                DF.format(grossTonnage),
                DF.format(subsidyStandard),
                DF.format(shipTypeCoefficient),
                DF.format(shipAgeCoefficient),
                DF.format(coastalDamageFactor));
        // 6. 计算补贴收益
        return baseSubsidyPerTon * grossTonnage * subsidyStandard * shipTypeCoefficient * (shipAgeCoefficient / coastalDamageFactor) ;
    }

    /**
     * 根据操作区域获取补贴标准
     *
     * @param parameter 参数对象
     * @param operationArea 操作区域
     * @return 补贴标准
     */
    private double getSubsidyStandard(Parameters parameter, String operationArea) {
        if (!operationArea.equalsIgnoreCase("内河") && !operationArea.equalsIgnoreCase("沿海")) {
            throw new IllegalArgumentException("未知的航行水域: " + operationArea);
        }
        double areaFactor = operationArea.equalsIgnoreCase("沿海") ? 1.2 : 1.0;
        double typeFactor = switch(parameter.getShipType().toLowerCase()) {
            case "客船", "液货船" -> 1.3;
            case "集装箱船" -> 1.1;
            default -> 1.0;
        };
        return areaFactor * typeFactor;
    }

    /**
     * 根据船型获取船型系数
     *
     * @param shipType 船型
     * @return 船型系数
     */
    private double getShipTypeCoefficient(String shipType) {
        // 根据船型返回船型系数
        return switch (shipType.toLowerCase()) {
            case "散货船", "矿砂船", "散装水泥船", "杂货船", "其他货船" -> 1.0;
            case "集装箱船", "冷藏船", "多用途船", "货滚船", "木材船" -> 1.2;
            case "客船", "客滚船", "客渡船", "客货渡", "液货船" -> 1.5;
            default -> throw new IllegalArgumentException("未知的船型: " + shipType);
        };
    }

    /**
     * 根据船龄和操作区域获取船龄系数
     *
     * @param shipAge 船龄
     * @param operationArea 操作区域
     * @param shipType 船型
     * @return 船龄系数
     */
    private double getShipAgeCoefficient(double shipAge, String operationArea, String shipType) {
        if (operationArea.equalsIgnoreCase("内河")) {
            return calculateShipAgeCoefficientForInland(shipAge, shipType);
        } else if (operationArea.equalsIgnoreCase("沿海")) {
            return calculateShipAgeCoefficientForCoastal(shipAge, shipType);
        } else {
            throw new IllegalArgumentException("未知的航行水域: " + operationArea);
        }
    }

    /**
     * 计算内河船龄系数
     *
     * @param shipAge 船龄
     * @param shipType 船型
     * @return 船龄系数
     */
    private double calculateShipAgeCoefficientForInland(double shipAge, String shipType) {
        if (shipType.equalsIgnoreCase("客船")) {
            if (shipAge >= 10 && shipAge <= 15) return 1.0;
            if (shipAge > 15 && shipAge <= 20) return 0.7;
            if (shipAge > 20 && shipAge <= 25) return 0.5;
            throw new IllegalArgumentException("内河客船船龄超出范围: " + shipAge + "，内河客船船龄范围为10-25年");
        } else {
            if (shipAge >= 10 && shipAge <= 20) return 1.0;
            if (shipAge > 20 && shipAge <= 25) return 0.7;
            if (shipAge > 25 && shipAge <= 30) return 0.5;
            throw new IllegalArgumentException("内河其他类型船船龄超出范围: " + shipAge + "，内河其他类型船船龄范围为10-30年");
        }
    }

    /**
     * 计算沿海船龄系数
     *
     * @param shipAge 船龄
     * @param shipType 船型
     * @return 船龄系数
     */
    private double calculateShipAgeCoefficientForCoastal(double shipAge, String shipType) {
        if (shipType.equalsIgnoreCase("客船")) {
            if (shipAge >= 10 && shipAge <= 18) return 1.0;
            if (shipAge > 18 && shipAge <= 22) return 0.7;
            if (shipAge > 22 && shipAge <= 25) return 0.5;
            throw new IllegalArgumentException("沿海客船船龄超出范围: " + shipAge + "，沿海客船船龄范围为10-25年");
        } else {
            if (shipAge >= 15 && shipAge <= 23) return 1.0;
            if (shipAge > 23 && shipAge <= 27) return 0.7;
            if (shipAge > 27 && shipAge <= 30) return 0.5;
            throw new IllegalArgumentException("沿海其他类型船船龄超出范围: " + shipAge + "，沿海其他类型船船龄范围为15-30年");
        }
    }

    /**
     * 计算运行维护成本
     *
     * @param powerUnit 动力单元
     * @return 运行维护成本
     */
    private double calculateMaintenanceCost(Powerunit powerUnit) {
        double overhaulPeriod = powerUnit.getOverhaulPeriod();  // 大修周期，单位为h
        double serviceLifeInDays = powerUnit.getServiceLife() * 365 * 12;  // 使用年限换算为小时数
        double majorOverhaulCost = serviceLifeInDays / overhaulPeriod * powerUnit.getMajorOverhaulPrice();  // 大修成本
        double minorOverhaulCost = powerUnit.getMinorOverhaulPrice() * (0.7 * powerUnit.getFailureRate() * serviceLifeInDays);  // 小修成本
        // 根据燃料类型增加维护成本调整因子
        String fuelType = powerUnit.getFuelType();
        double maintenanceFactor = switch (fuelType) {
            case "绿色甲醇", "低硫油" -> 0.9; // 绿色甲醇和低硫油维护成本较低
            case "灰色甲醇", "高硫油" -> 1.1; // 灰色甲醇和高硫油维护成本较高
            default -> 1.0; // 其他燃料类型维持原始成本
        };
        return (majorOverhaulCost + minorOverhaulCost) * maintenanceFactor;  // 返回总的维护成本
    }
    /**
     * 计算运行维护成本（包括港口使用费）
     *
     * @param powerUnit 动力单元
     * @return 运行维护成本
     */
    private double calculateMaintenanceCostAddPoint(Powerunit powerUnit,Parameters parameter) {
        // 1. 时间单位换算（年→小时）
        double overhaulPeriod = powerUnit.getOverhaulPeriod();  // 大修周期，单位为h
        double serviceLifeInHours = powerUnit.getServiceLife() * 365 * 24;  // 使用年限换算为小时数
        //2. 大修成本（取整次数）
        int overhaulTimes = (int) (serviceLifeInHours / overhaulPeriod);
        double majorOverhaulCost = overhaulTimes * powerUnit.getMajorOverhaulPrice(); //大修成本
        // 3. 小修成本（基于故障率，单位：小时/次）
        double totalFailures = serviceLifeInHours / powerUnit.getFailureRate(); // 总故障次数
        double minorOverhaulCost = totalFailures * powerUnit.getMinorOverhaulPrice();;
        //double minorOverhaulCost = powerUnit.getMinorOverhaulPrice() * (0.7 * powerUnit.getFailureRate() * serviceLifeInDays);  // 小修成本
        // 根据燃料类型增加维护成本调整因子
        String fuelType = powerUnit.getFuelType();
        double maintenanceFactor = switch (fuelType) {
            case "绿色甲醇", "低硫油" -> 0.9; // 绿色甲醇和低硫油维护成本较低
            case "灰色甲醇", "高硫油" -> 1.1; // 灰色甲醇和高硫油维护成本较高
            default -> 1.0; // 其他燃料类型维持原始成本
        };
        // 计算总维护成本（大修成本 + 小修成本） × 维护成本调整因子
        double totalMaintenanceCost = (majorOverhaulCost + minorOverhaulCost) * maintenanceFactor;
        // 计算港口使用费
        String segmentName = parameter.getSegment(); // 例如 "大连-天津"
        List<String> ports = parsePortsFromSegment(segmentName);
        CalculationUtils calculationUtils = new CalculationUtils();
        double portUsageCost = parameter.getWaterArea().equals("沿海") ?
                calculateBohaiPortFees(ports) * calculationUtils.calculateCargoTonnage(powerUnit, parameter):
                getTotalPortUsageFee() * calculationUtils.calculateCargoTonnage(powerUnit, parameter);
        // 新增水域系数（沿海1.2，内河1.0）
        double waterAreaFactor = parameter.getWaterArea().equals("沿海") ? 1.2 : 1.0;
        // 新增船舶类型系数（基于行业维护成本差异）
        double shipTypeFactor = switch(parameter.getShipType().toLowerCase()) {
            case "散货船" -> 1.05;  // 装卸磨损大[1,3]
            case "液货船" -> 1.25;  // 需特殊防腐处理[8]
            case "集装箱船" -> 1.15; // 频繁靠泊增加维护[4,6]
            case "客船" -> 1.3;    // 内饰设备维护成本高[7,8]
            case "滚装船" -> 1.18; // 跳板机构维护复杂
            case "渔船" -> 1.35;   // 恶劣作业环境[9]
            default -> 1.0;
        };
        // 最终成本 = (基础维护成本 × 燃料系数 + 港口费) × 水域系数 × 船型系数
        log.info("船舶运行维护成本指标汇总:动力单元ID: [PU{}] 大小修维护成本={}元 燃料系数={} 港口费={}元 水域系数={} 船龄系数={}",
                powerUnit.getId(),
                DF.format(majorOverhaulCost + minorOverhaulCost),
                DF.format(maintenanceFactor),
                DF.format(portUsageCost),
                DF.format(waterAreaFactor),
                DF.format(shipTypeFactor));
        return  (totalMaintenanceCost + portUsageCost) * waterAreaFactor * shipTypeFactor;
    }

    /**
     * 获取所有港口的港口使用费总和(内河，长江下游水系)
     *
     * @return 港口使用费总和（元/吨）
     */
    public double getTotalPortUsageFee() {
        // 定义所有港口的港口使用费
        double[] portUsageFees = {
                20, // 九江港
                18, // 安庆港
                22, // 芜湖港
                15, // 马鞍山港
                25, // 南京港
                20, // 镇江港
                22, // 南通港
                30  // 上海港
        };
        // 计算总和
        double totalFee = 0;
        for (double fee : portUsageFees) {
            totalFee += fee;
        }
        return totalFee;
    }

    // 计算洗涤塔成本（高硫油）
    private double calculateScrubberCost(Parameters parameter) {
        double scrubberBaseCost = 500000; // 基础洗涤塔成本
        double scrubberCostPerTonnage = 10; // 每吨额外成本
        return scrubberBaseCost + scrubberCostPerTonnage * parameter.getShipTonnage();
    }

    // 计算绿色甲醇的环保补贴
    private double calculateGreenMethanolSubsidy(double fuelConsumptionPerKm,double fuelPrice) {
        // 假设年行驶里程为150000
        double annualMileage = 150000;
        // 绿色甲醇补贴率（假设补贴为10%的燃料价格）
        double subsidyRate = 0.1;
        // 计算补贴金额
        double subsidyAmount = subsidyRate * annualMileage * fuelConsumptionPerKm * fuelPrice;
        // 日志记录计算的补贴金额
        logger.info("绿色甲醇补贴计算: 年行驶里程: {}, 每公里消耗: {}, 补贴金额: {}", annualMileage, fuelConsumptionPerKm, subsidyAmount);
        return subsidyAmount;
    }

    // 计算灰色甲醇的碳排放成本
    private double calculateCarbonEmissionCost(Powerunit powerUnit, double fuelConsumptionPerKm) {
        double carbonTaxRate = 50; // 假设碳税为每吨50元
        double emissionFactor = powerUnit.getCarbonConversionFactor(); // 每吨燃料的碳排放因子
        double annualMileage = 150000; // 假设船舶年行驶里程为150000
        return carbonTaxRate * emissionFactor * annualMileage * fuelConsumptionPerKm;
    }
    //更新环渤海港口费用计算
    private double calculateBohaiPortFees(List<String> ports) {
        Map<String, Double> portFees = Map.of(
                "大连港", 25.0,
                "秦皇岛港", 20.0,
                "唐山港", 18.0,
                "天津港", 28.0,
                "青岛港", 30.0,
                "烟台港", 22.0
        );
        return ports.stream()
                .mapToDouble(port -> portFees.getOrDefault(port, 15.0))
                .sum();
    }

    /**
     * 计算LNG补贴总额（筛选有补贴的港口并累加）
     * @param ports 挂靠港口列表（如 ["天津港", "青岛港", "烟台港"]）
     * @return LNG补贴总额
     */
    private double calculateLNGSubsidy(List<String> ports, Powerunit powerUnit) {
        Map<String, Double> baseSubsidies = Map.of(
                "天津港", 800.0,
                "青岛港", 600.0
        );
        // 吨位系数
        double sizeFactor = switch (powerUnit.getApplicableShipTonnage()) {
            case "大型船舶" -> 1.5;
            case "中型船舶、大型船舶" -> 1.5;
            case "中型船舶" -> 1.2;
            case "小型船舶、中型船舶" -> 1.0;
            default -> 1.0;
        };
        return ports.stream()
                .filter(baseSubsidies::containsKey)
                .mapToDouble(port -> baseSubsidies.get(port) * sizeFactor)
                .sum();
    }

    // 新增方法：从航段名解析港口（例如 "大连-天津" -> ["大连港", "天津港"]）
    private List<String> parsePortsFromSegment(String segmentName) {
        String[] portNames = segmentName.split("-");
        return Arrays.stream(portNames)
                .map(name -> name + "港") // 补充"港"字（根据实际数据调整）
                .collect(Collectors.toList());
    }

    /**
     * 核心方法：计算绿色动力vs柴油基线的差异成本（全链路单位统一为美元）
     * @param powerUnit 数据库获取的动力单元（价格单位：美元；尺寸单位：mm；油耗单位：g/kWh）
     * @return 总差异成本（单位：美元）：正=绿色更贵，负=绿色更经济
     */
    public double calculateGreenVsDieselDeltaCost(Powerunit powerUnit) {
        // 1. 获取用户参数（单位：航段长度=海里；吨位=吨；航速要求=节）
        Parameters parameter = parameterMapper.findById(1L);
        if (parameter == null) {
            throw new RuntimeException("未查询到parameters的记录，请先插入用户参数！");
        }
        validateParams(powerUnit, parameter);
        // 2. 基础参数提取（统一单位标注）
        int T_v = powerUnit.getServiceLife(); // 评估寿命：年
        String fuelType = powerUnit.getFuelType();
        double shipTonnage = parameter.getShipTonnage(); // 船型吨位：吨
        double deadWeight = parameter.getDeadWeightTonnage(); // 载重吨位：吨
        String segment = parameter.getSegment();
        double segmentLength = inlandRiverSegmentMapper.selectSegmentLengthBySegment(segment); // 航段长度：海里
        // 3. 构建柴油基线（单位与绿色方案完全匹配：价格=美元，油耗=g/kWh）
        Powerunit dieselBaseline = buildDieselBaseline(powerUnit, parameter);
        // 4. 计算6大差异指标（全链路单位统一为美元）
        double deltaInitial = calculateDeltaInitialCost(powerUnit, dieselBaseline); // 美元
        double deltaMaintenance = calculateDeltaMaintenance(powerUnit, dieselBaseline, parameter, T_v); // 美元
        double cargoLoss = calculateCargoLossTotal(powerUnit, dieselBaseline, parameter, T_v); // 美元
        double deltaEmissionPenalty = calculateDeltaEmissionPenalty(powerUnit, parameter, T_v); // 美元
        double deltaRetirement = calculateDeltaRetirement(powerUnit, dieselBaseline, parameter); // 美元
        double deltaSubsidy = calculateDeltaSubsidy(fuelType, T_v); // 美元
        // 5. 总差异成本（单位：美元）
        double deltaTotal = deltaInitial + deltaMaintenance + cargoLoss + deltaEmissionPenalty
                - deltaRetirement - deltaSubsidy;
        // 日志输出（补充单位说明）
        log.info("=== 差异成本结果（燃料：{}，型号：{}，评估年限：{}年） ===",
                fuelType, powerUnit.getModel(), T_v);
        log.info("基础参数：航段[{}，{}海里]，船型吨位[{}吨]，载重[{}吨]",
                segment, DF.format(segmentLength), DF.format(shipTonnage), DF.format(deadWeight));
        log.info("投入差异：{} 美元 | 运维差异：{} 美元 | 舱容损失：{} 美元",
                DF.format(deltaInitial), DF.format(deltaMaintenance), DF.format(cargoLoss));
        log.info("罚款差异：{} 美元 | 报废差异：{} 美元 | 补贴差异：{} 美元",
                DF.format(deltaEmissionPenalty), DF.format(deltaRetirement), DF.format(deltaSubsidy));
        log.info("总差异成本：{} 美元（正=绿色更贵，负=绿色更经济）", DF.format(deltaTotal));
        return -deltaTotal;
    }
    // ========================= 4. 核心子方法（单位转换全标注+修正） =========================
    /**
     * 参数校验
     */
    private void validateParams(Powerunit powerUnit, Parameters parameter) {
        // 动力单元参数（单位合法性）
        if (powerUnit == null) throw new IllegalArgumentException("动力单元不能为空！");
        if (powerUnit.getFuelType() == null || powerUnit.getFuelType().isEmpty()) {
            throw new IllegalArgumentException("动力单元「燃料类型」不能为空！");
        }
        if (powerUnit.getServiceLife() == null || powerUnit.getServiceLife() <= 0) {
            throw new IllegalArgumentException("动力单元「使用年限」必须>0（单位：年）！");
        }
        if (powerUnit.getPrice() <= 0) {
            throw new IllegalArgumentException("动力单元「价格」必须>0（单位：美元）！");
        }
        if (powerUnit.getMinConsumption() <= 0) {
            throw new IllegalArgumentException("动力单元「最低消耗」必须>0（单位：g/kWh）！");
        }
        // 用户参数（单位合法性）
        if (parameter.getWaterArea() == null || parameter.getWaterArea().isEmpty()) {
            throw new IllegalArgumentException("参数（id=1）「水域」不能为空！");
        }
        if (parameter.getShipTonnage() <= 0 || parameter.getDeadWeightTonnage() <= 0) {
            throw new IllegalArgumentException("参数（id=1）「船型吨位/载重吨位」必须>0（单位：吨）！");
        }
        if (parameter.getSegment() == null || parameter.getSegment().isEmpty()) {
            throw new IllegalArgumentException("参数（id=1）「航段」不能为空！");
        }
    }
    /**
     * 构建柴油基线（单位与绿色方案严格匹配）
     * @param powerUnit 绿色动力单元（价格=美元，油耗=g/kWh，尺寸=mm）
     * @return 柴油基线（单位完全对齐）
     */
    private Powerunit buildDieselBaseline(Powerunit powerUnit, Parameters parameter) {
        Powerunit diesel = new Powerunit();
        // 匹配绿色方案的核心属性（单位一致）
        diesel.setModel("Diesel-Baseline-" + parameter.getShipType());
        diesel.setFuelType("柴油");
        diesel.setPowerType("柴油内燃机动力系统");
        diesel.setApplicableShipType(parameter.getShipType());
        diesel.setApplicableShipTonnage(powerUnit.getApplicableShipTonnage());
        diesel.setApplicableWaterArea(parameter.getWaterArea());
        diesel.setRatedPower(powerUnit.getRatedPower()); // 功率：kW
        diesel.setServiceLife(powerUnit.getServiceLife()); // 年限：年
        // 柴油基线固定参数（单位：美元/g/kWh/小时）
        diesel.setPrice(switch (powerUnit.getApplicableShipTonnage()) {
            case "大型船舶" -> 8000000.0; // 美元
            case "中型船舶" -> 4000000.0; // 美元
            case "小型船舶" -> 1500000.0; // 美元
            default -> 3000000.0; // 美元
        });
        diesel.setDiscountRate(0.05); // 无单位
        diesel.setMinConsumption(220.0); // 最低油耗：g/kWh
        diesel.setFailureRate(5000.0); // 平均无故障时间：小时
        diesel.setOverhaulPeriod(8000); // 大修周期：小时
        diesel.setMajorOverhaulPrice(switch (powerUnit.getApplicableShipTonnage()) {
            case "大型船舶" -> 1200000.0; // 美元
            case "中型船舶" -> 600000.0; // 美元
            case "小型船舶" -> 200000.0; // 美元
            default -> 500000.0; // 美元
        });
        diesel.setMinorOverhaulPrice(diesel.getMajorOverhaulPrice() * 0.2); // 美元
        diesel.setCarbonConversionFactor(0.25); // 碳转换系数：吨碳/吨燃料
        diesel.setFuelPrice(800.0); // 燃料价格：元/吨
        return diesel;
    }
    /**
     * 设备投入差异（单位：美元）
     * 逻辑：绿色动力价格（美元） - 柴油动力价格（美元）
     */
    private double calculateDeltaInitialCost(Powerunit powerUnit, Powerunit dieselBaseline) {
        return powerUnit.getPrice() - dieselBaseline.getPrice();
    }
    /**
     * 运维差异（单位：美元）
     * 逻辑：（绿色年运维成本 - 柴油年运维成本）× 评估年限（年）
     */
    private double calculateDeltaMaintenance(Powerunit powerUnit, Powerunit dieselBaseline,
                                             Parameters parameter, int T_v) {
        double powerAnnual = calculateAnnualMaintenance(powerUnit, parameter); // 美元/年
        double dieselAnnual = calculateAnnualMaintenance(dieselBaseline, parameter); // 美元/年
        return (powerAnnual - dieselAnnual) * T_v;
    }
    /**
     * 单年运维成本（单位：美元/年）
     * 组成：大修成本（美元） + 小修成本（美元） + 港口排放费（美元）
     */
    private double calculateAnnualMaintenance(Powerunit powerUnit, Parameters parameter) {
        String fuelType = powerUnit.getFuelType();
        double serviceLife = powerUnit.getServiceLife(); // 年
        double overhaulPeriod = powerUnit.getOverhaulPeriod(); // 大修周期：小时
        double failureRate = powerUnit.getFailureRate(); // 无故障时间：小时
        // 1. 大修成本（单位：美元/年）
        // 年大修次数 = 总运行小时 / 大修周期 → 总运行小时 = 年限×365天×24小时
        double annualOverhaulTimes = (serviceLife * 365 * 24.0) / overhaulPeriod;
        double annualOverhaulCost = annualOverhaulTimes * powerUnit.getMajorOverhaulPrice(); // 美元/年
        // 2. 小修成本（单位：美元/年）
        // 年故障次数 = 总运行小时 / 无故障时间
        double annualFailureTimes = (serviceLife * 365 * 24.0) / failureRate;
        double annualMinorCost = annualFailureTimes * powerUnit.getMinorOverhaulPrice(); // 美元/年
        // 3. 港口排放费（单位：美元/年）→ 元转美元
        double portFee = 0.0;
        if (!isBatteryType(fuelType)) {
            // 小时油耗：g/kWh × kW → g/h → 转吨/h（÷1000000）
            double hourlyFuel_g = powerUnit.getMinConsumption() * powerUnit.getRatedPower(); // g/h
            double hourlyFuel_ton = hourlyFuel_g / 1000000.0; // 吨/h
            // 年燃料消耗量：吨/h × 小时/年 → 吨/年
            int annualTrips = calculateAnnualTrips(powerUnit, parameter); // 年运输次数
            double voyageTime_h = getSegmentLength(parameter) / calculateShipSpeed(powerUnit, parameter); // 单航次时间：h
            double annualFuel_ton = hourlyFuel_ton * voyageTime_h * annualTrips; // 吨/年
            // 港口费：元/吨 × 吨/年 → 元/年 → 转美元/年（÷汇率）
            double portFee_cny = annualFuel_ton * PORT_EMISSION_FEE_MAP.get(fuelType); // 元/年
            portFee = portFee_cny / EXCHANGE_RATE; // 美元/年
        }
        return annualOverhaulCost + annualMinorCost + portFee;
    }
    /**
     * 舱容损失总额（单位：美元）
     * 逻辑：年货运损失（美元/年）× 评估年限（年）
     */
    private double calculateCargoLossTotal(Powerunit powerUnit, Powerunit dieselBaseline,
                                           Parameters parameter, int T_v) {
        double TCV = SHIP_TCV_MAP.getOrDefault(powerUnit.getApplicableShipTonnage(), 2000.0); // 总舱容：m³
        double deadWeight = parameter.getDeadWeightTonnage(); // 载重：吨
        String shipType = parameter.getShipType();
        // 1. 计算系统体积（单位：m³）→ 核心修正：电池体积单位转换
        double powerVsystem = calculateFuelSystemVolume(powerUnit, parameter); // 绿色方案系统体积：m³
        double dieselVsystem = calculateFuelSystemVolume(dieselBaseline, parameter); // 柴油系统体积：m³
        // 2. 舱容损失率（无单位，%）→ 负则无损失
        double CSL = Math.max(0, (powerVsystem - dieselVsystem) / TCV * 100);
        if (CSL == 0) return 0.0;
        // 3. 年货运损失（单位：美元/年）
        int annualTrips = calculateAnnualTrips(powerUnit, parameter); // 年运输次数
        double freightRate = getFreightRate(shipType); // 运价：元/吨
        // 年损失：损失率×载重×运价×运输次数×载运率 → 元/年 → 转美元/年
        double annualLoss_cny = (CSL / 100) * deadWeight * freightRate * annualTrips * AVG_LOAD_RATE; // 元/年
        double annualLoss_usd = annualLoss_cny / EXCHANGE_RATE; // 美元/年
        // 4. 总损失（美元）
        return annualLoss_usd * T_v;
    }
    /**
     * 计算燃料/电池系统体积（单位：m³）→ 修正电池体积单位转换
     * 假设：Powerunit的length/width/height字段单位为「毫米（mm）」
     */
    private double calculateFuelSystemVolume(Powerunit powerUnit, Parameters parameter) {
        String fuelType = powerUnit.getFuelType();
        if (isBatteryType(fuelType)) {
            // 电池类：长×宽×高（mm）→ 转m³（1m³=10^9 mm³）× 系统系数
            double length_mm = powerUnit.getLength();
            double width_mm = powerUnit.getWidth();
            double height_mm = powerUnit.getHeight();
            // 修正：原代码÷1000000（cm³转m³），现改为÷1000000000（mm³转m³）
            double batteryVolume_m3 = (length_mm * width_mm * height_mm) / 1000000000.0;
            return batteryVolume_m3 * FUEL_SYSTEM_K_MAP.get(fuelType);
        } else {
            // 非电池类：按能量需求→燃料体积→系统体积（m³）
            double segmentLength_nmile = getSegmentLength(parameter); // 航段：海里
            double speed_kn = calculateShipSpeed(powerUnit, parameter); // 航速：节（1节=1海里/小时）
            double voyageTime_h = segmentLength_nmile / speed_kn; // 航次时间：小时
            // 单航次能量需求：kW × h × 负载系数 → kWh → 转kJ（1kWh=3600kJ）
            double E_voyage_kWh = powerUnit.getRatedPower() * voyageTime_h * LOAD_FACTOR; // kWh
            double E_voyage_kJ = E_voyage_kWh * 3600; // kJ
            // 燃料净体积：kJ ÷ (kJ/L) → L → 转m³（÷1000）
            double ved_kJ_L = FUEL_VED_MAP.get(fuelType);
            double fuelVolume_L = E_voyage_kJ / ved_kJ_L; // L
            double fuelVolume_m3 = fuelVolume_L / 1000.0; // m³
            // 系统体积：燃料体积×系数（含储罐）
            return fuelVolume_m3 * FUEL_SYSTEM_K_MAP.get(fuelType);
        }
    }
    /**
     * 排放罚款差异（单位：美元）
     * 逻辑：（绿色ECA年罚款 - 柴油ECA年罚款）× 评估年限（年）
     */
    private double calculateDeltaEmissionPenalty(Powerunit powerUnit,
                                                 Parameters parameter, int T_v) {
        // 非ECA区域无罚款
        if (parameter.getEcaRegion() == null || !parameter.getEcaRegion().contains("ECA")) {
            return 0.0;
        }
        String fuelType = powerUnit.getFuelType();
        double ratedPower_kW = powerUnit.getRatedPower(); // 功率：kW
        double annualHours_h = calculateAnnualOperatingHours(powerUnit, parameter); // 年运行小时：h
        // 1. 绿色方案ECA罚款（美元/年）
        double powerPenalty_cny = 0.0;
        if (!isBatteryType(fuelType)) {
            // 罚款：元/kWh × kW × h → 元/年
            powerPenalty_cny = ECA_PENALTY_MAP.get(fuelType) * ratedPower_kW * annualHours_h;
        }
        double powerPenalty_usd = powerPenalty_cny / EXCHANGE_RATE; // 美元/年
        // 2. 柴油方案ECA罚款（美元/年）
        double dieselPenalty_cny = ECA_PENALTY_MAP.get("柴油") * ratedPower_kW * annualHours_h; // 元/年
        double dieselPenalty_usd = dieselPenalty_cny / EXCHANGE_RATE; // 美元/年
        // 3. 差异总额（美元）
        return (powerPenalty_usd - dieselPenalty_usd) * T_v;
    }
    /**
     * 报废收益差异（单位：美元）
     * 逻辑：绿色报废收益（美元） - 柴油报废收益（美元）
     */
    private double calculateDeltaRetirement(Powerunit powerUnit, Powerunit dieselBaseline, Parameters parameter) {
        return calculateRetirementIncome(powerUnit, parameter) - calculateRetirementIncome(dieselBaseline, parameter);
    }
    /**
     * 单动力单元报废收益（单位：美元）
     * 组成：动力折价（美元） + 政府补贴（美元）
     */
    private double calculateRetirementIncome(Powerunit powerUnit, Parameters parameter) {
        // 1. 动力折价：2×价格（美元）×折价率 → 美元（主辅机各1台）
        double unitDiscount = 2 * powerUnit.getPrice() * powerUnit.getDiscountRate(); // 美元
        // 2. 政府补贴：元转美元
        double shipTonnage_ton = parameter.getShipTonnage(); // 吨
        double areaFactor = parameter.getWaterArea().equals("沿海") ? 1.2 : 1.0; // 无单位
        double shipTypeFactor = switch (parameter.getShipType().toLowerCase()) {
            case "客船", "液货船" -> 1.5;
            case "集装箱船" -> 1.2;
            default -> 1.0;
        }; // 无单位
        // 补贴：元/吨 × 吨 × 系数 → 元 → 转美元
        double subsidy_cny = BASE_SUBSIDY_PER_TON * shipTonnage_ton * areaFactor * shipTypeFactor; // 元
        double subsidy_usd = subsidy_cny / EXCHANGE_RATE; // 美元
        return unitDiscount + subsidy_usd;
    }
    /**
     * 补贴差异（单位：美元）
     * 逻辑：绿色年补贴（美元/年）× 评估年限（年） - 柴油补贴（0）
     */
    private double calculateDeltaSubsidy(String fuelType, int T_v) {
        // 绿色年补贴：元/年 → 转美元/年
        double annualSubsidy_cny = GREEN_FUEL_ANNUAL_SUBSIDY.get(fuelType); // 元/年
        double annualSubsidy_usd = annualSubsidy_cny / EXCHANGE_RATE; // 美元/年
        // 柴油无补贴，差异=绿色总补贴
        return annualSubsidy_usd * T_v;
    }
    // ========================= 5. 通用工具方法（单位全标注） =========================
    /**
     * 判断是否为电池类型燃料（无燃料消耗，无需计算油耗）
     */
    private boolean isBatteryType(String fuelType) {
        return fuelType.contains("电池");
    }
    /**
     * 获取航段长度（单位：海里）
     */
    private double getSegmentLength(Parameters parameter) {
        return inlandRiverSegmentMapper.selectSegmentLengthBySegment(parameter.getSegment());
    }
    /**
     * 计算船舶航速（单位：节，1节=1海里/小时）
     * - 电池类按用户设定的最低航速（节），其他按功率-吨位公式计算
     */
    private double calculateShipSpeed(Powerunit powerUnit, Parameters parameter) {
        if (isBatteryType(powerUnit.getFuelType()) && parameter.getMinSpeedRequirement() != null) {
            try {
                return Double.parseDouble(parameter.getMinSpeedRequirement()); // 节
            } catch (NumberFormatException e) {
                throw new RuntimeException("参数「最低航速要求」格式错误，需为数字（单位：节）", e);
            }
        }
        // 公式：航速（节）= 0.85（阻力系数）× 功率^0.5（kW） / 载重^0.3（吨）
        return 0.85 * Math.pow(powerUnit.getRatedPower(), 0.5) / Math.pow(parameter.getDeadWeightTonnage(), 0.3);
    }
    /**
     * 计算年运输次数（无单位，整数）
     */
    private int calculateAnnualTrips(Powerunit powerUnit, Parameters parameter) {
        double speed_kn = calculateShipSpeed(powerUnit, parameter); // 节
        double segmentLength_nmile = getSegmentLength(parameter); // 海里
        // 单航次航行时间：海里 ÷ 节 → 小时
        double sailingTime_h = segmentLength_nmile / speed_kn;
        // 装卸时间：沿海10天×24h，内河8天×24h → 小时
        int loadingTime_h = parameter.getWaterArea().equals("沿海") ? 10 * 24 : 8 * 24;
        // 年总运营小时：沿海300天×24h，内河350天×24h → 小时
        double annualTotalHours_h = (parameter.getWaterArea().equals("沿海") ? 300 : 350) * 24.0;
        // 年运输次数 = 年总小时 ÷ 单航次总时间（航行+装卸）
        return (int) Math.floor(annualTotalHours_h / (sailingTime_h + loadingTime_h));
    }
    /**
     * 计算年运行小时数（单位：小时/年）
     */
    private double calculateAnnualOperatingHours(Powerunit powerUnit, Parameters parameter) {
        int annualTrips = calculateAnnualTrips(powerUnit, parameter); // 年运输次数
        double segmentLength_nmile = getSegmentLength(parameter); // 海里
        double speed_kn = calculateShipSpeed(powerUnit, parameter); // 节
        // 年运行小时 = 运输次数 × 单航次航行时间（小时）
        return annualTrips * (segmentLength_nmile / speed_kn);
    }
    /**
     * 按船型获取年平均运价（单位：元/吨）
     */
    private double getFreightRate(String shipType) {
        return switch (shipType.toLowerCase()) {
            case "集装箱船" -> 80.0;
            case "散货船" -> 60.0;
            case "液货船" -> 100.0;
            case "客船" -> 50.0;
            default -> 60.0;
        };
    }

}