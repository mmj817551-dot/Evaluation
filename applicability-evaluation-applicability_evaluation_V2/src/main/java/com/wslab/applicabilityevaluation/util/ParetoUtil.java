package com.wslab.applicabilityevaluation.util;

import com.wslab.applicabilityevaluation.model.po.EvaluationResult;
import com.wslab.applicabilityevaluation.model.po.Paretofront;
import lombok.extern.slf4j.Slf4j;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * 帕累托优化工具类，提供方法用于遍历法筛选评估结果中的最优解。
 */
@Slf4j
public class ParetoUtil {

    // 全局帕累托前沿（线程安全）
    private static final List<EvaluationResult> globalParetoFront = new ArrayList<>();

    private static final double ECONOMIC_THRESHOLD = 1e3;  // 经济性阈值
    private static final double EMISSION_THRESHOLD = 1e-4;  // 排放性阈值

    /**
     * 更新全局帕累托前沿，输入单个评估结果进行帕累托筛选。
     *
     * @param newResult 新的评估结果
     */
    public static void updateParetoFrontWithSingleResult(EvaluationResult newResult) {
        // 调整新结果的排放值
        EvaluationResult adjustedResult = adjustEmissionValue(newResult);

        // 检查新结果是否被现有帕累托前沿支配
        if (isDominatedByParetoFront(adjustedResult)) {
            return; // 如果被支配，则不需要更新帕累托前沿
        }

        // 移除被新结果支配的帕累托前沿解
        removeDominatedSolutions(adjustedResult);

        // 将新结果加入帕累托前沿
        globalParetoFront.add(adjustedResult);

        log.info("Global Pareto Front size: {}", globalParetoFront.size());
    }

    /**
     * 获取当前全局帕累托前沿的结果。
     *
     * @return 当前全局帕累托前沿（转换为 Paretofront 对象列表）
     */
    public static List<Paretofront> getGlobalParetoFront() {
        List<Paretofront> paretoFrontList = new ArrayList<>();
        for (EvaluationResult result : globalParetoFront) {
            paretoFrontList.add(new Paretofront(
                    result.getId(),
                    result.getEconomicValue(),
                    result.getEmissionValue(),
                    result.getSafetyValue(),
                    result.getFuelAvailabilityValue(),
                    result.getTechnologyMaturityValue()
            ));
        }
        return paretoFrontList;
    }

    /**
     * 调整排放值并反转
     *
     * @param result 输入的评估结果
     * @return 调整后的评估结果
     */
    private static EvaluationResult adjustEmissionValue(EvaluationResult result) {
        double adjustedEmissionValue = (result.getEmissionValue() > 0)
                ? (1.0 / result.getEmissionValue())
                : Double.MAX_VALUE;
        return new EvaluationResult(
                result.getId(),
                result.getEconomicValue(),
                adjustedEmissionValue,
                result.getSafetyValue(),
                result.getFuelAvailabilityValue(),
                result.getTechnologyMaturityValue()
        );
    }

    /**
     * 检查新结果是否被当前帕累托前沿支配。
     *
     * @param newResult 新的评估结果
     * @return 如果被支配返回 true，否则返回 false
     */
    private static boolean isDominatedByParetoFront(EvaluationResult newResult) {
        for (EvaluationResult existingResult : globalParetoFront) {
            if (dominates(existingResult, newResult)) {
                return true; // 如果现有解支配新解，返回 true
            }
        }
        return false;
    }

    /**
     * 移除被新结果支配的帕累托前沿解。
     *
     * @param newResult 新的评估结果
     */
    private static void removeDominatedSolutions(EvaluationResult newResult) {
        globalParetoFront.removeIf(existingResult -> dominates(newResult, existingResult));
    }

    /**
     * 判断某个评估结果是否支配另一个结果。
     *
     * @param a 评估结果 A
     * @param b 评估结果 B
     * @return 如果 A 支配 B，返回 true，否则返回 false
     */
    private static boolean dominates(EvaluationResult a, EvaluationResult b) {
        boolean atLeastOneBetter = false;

        // 比较经济性、排放性，考虑阈值
        if (Math.abs(a.getEconomicValue() - b.getEconomicValue()) > ECONOMIC_THRESHOLD && a.getEconomicValue() > b.getEconomicValue()) {
            atLeastOneBetter = true;
        }
        if (Math.abs(a.getEmissionValue() - b.getEmissionValue()) > EMISSION_THRESHOLD && a.getEmissionValue() > b.getEmissionValue()) {
            atLeastOneBetter = true;
        }

        // 比较其他指标
        if (a.getSafetyValue() > b.getSafetyValue()) atLeastOneBetter = true;
        if (a.getFuelAvailabilityValue() > b.getFuelAvailabilityValue()) atLeastOneBetter = true;
        if (a.getTechnologyMaturityValue() > b.getTechnologyMaturityValue()) atLeastOneBetter = true;

        // 确保 a 的所有指标都不比 b 差
        return atLeastOneBetter &&
                (Math.abs(a.getEconomicValue() - b.getEconomicValue()) <= ECONOMIC_THRESHOLD || a.getEconomicValue() >= b.getEconomicValue()) &&
                (Math.abs(a.getEmissionValue() - b.getEmissionValue()) <= EMISSION_THRESHOLD || a.getEmissionValue() >= b.getEmissionValue()) &&
                a.getSafetyValue() >= b.getSafetyValue() &&
                a.getFuelAvailabilityValue() >= b.getFuelAvailabilityValue() &&
                a.getTechnologyMaturityValue() >= b.getTechnologyMaturityValue();
    }
    /**
     * 清理全局帕累托前沿，释放空间。
     */
    public static synchronized void clearGlobalParetoFront() {
        // 清空帕累托前沿
        globalParetoFront.clear();
        log.info("Global Pareto Front has been cleared.");
    }
}
