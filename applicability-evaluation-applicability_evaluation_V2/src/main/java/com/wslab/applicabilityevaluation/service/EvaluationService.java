package com.wslab.applicabilityevaluation.service;
import com.wslab.applicabilityevaluation.model.po.Paretofront;
import com.wslab.applicabilityevaluation.model.vo.EvaluationResultVO;
import com.wslab.applicabilityevaluation.model.vo.NSGA2ResultVO;
import java.util.List;
/**
 * 评估服务接口，定义评估计算和结果处理的核心方法。
 */
public interface EvaluationService {
    /**
     * 执行遍历法评估并返回帕累托最优解。
     *
     * @return 帕累托最优解列表。
     */
    List<NSGA2ResultVO>   calculateAndSaveIndicators();
    /**
     * 执行遍历法评估并返回帕累托最优解,只考虑动力单元组件
     *
     * @return 帕累托最优解列表。
     */
    List<NSGA2ResultVO>   calculateAndSaveIndicatorsSingle();
    /**
     * 查询所有五大指标的计算结果。
     *
     * @return 所有评估结果列表。
     */
    List<EvaluationResultVO> getAllResults();
    /**
     * 获取遍历法的帕累托最优解。
     *
     * @return 帕累托最优解列表。
     */
    List<Paretofront> getParetoOptimalSolutions();
    /**
     * 运行NSGA-II进行多目标优化，返回优化后的个体列表。
     * @return NSGA-II算法的最优解个体列表。
     */
    List<NSGA2ResultVO> runNSGA2Optimization();
    /**
     * 运行NSGA-II进行多目标优化，返回优化后的个体列表。
     * @return NSGA-II算法的最优解个体列表。
     */
    List<NSGA2ResultVO> runNSGA2OptimizationSingle();
    /**
     * 计算系统评估结果的可信度。
     *
     * @return 系统评估的可信度值
     */
    double calculateReliability();
}