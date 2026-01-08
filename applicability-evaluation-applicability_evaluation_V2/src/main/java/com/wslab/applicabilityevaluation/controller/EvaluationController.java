package com.wslab.applicabilityevaluation.controller;
import com.wslab.applicabilityevaluation.model.po.Paretofront;
import com.wslab.applicabilityevaluation.model.vo.EvaluationResultVO;
import com.wslab.applicabilityevaluation.model.vo.NSGA2ResultVO;
import com.wslab.applicabilityevaluation.service.EvaluationService;
import com.wslab.applicabilityevaluation.model.po.Parameters;
import com.wslab.applicabilityevaluation.service.ParameterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import java.util.List;
import io.swagger.v3.oas.annotations.Operation;
/**
 * 评估控制器类，处理适用性评估的HTTP请求。
 * 提供遍历法和NSGA-II算法两种评估方法，
 * 并支持五大指标的结果查询、参数插入和可信度计算。
 */
@RestController
@RequestMapping("/evaluation")
public class EvaluationController {

    private final EvaluationService evaluationService;
    private final ParameterService parameterService;
    @Autowired
    public EvaluationController(EvaluationService evaluationService, ParameterService parameterService) {
        this.evaluationService = evaluationService;
        this.parameterService = parameterService;
    }
    /**
     * 执行遍历法评估并返回帕累托最优解。
     *
     * @return 帕累托最优解列表。
     */
    @Operation(summary = "优化评估", description = "使用优化评估计算并返回最优解")
    @GetMapping("/traversing")
    public List<NSGA2ResultVO> evaluateUsingTraversal() {
        //return evaluationService.calculateAndSaveIndicators();
        return evaluationService.calculateAndSaveIndicatorsSingle();
    }

    /**
     * 查询所有五大指标的计算结果。
     *
     * @return 所有评估结果列表。
     */
    @Operation(summary = "生成方案", description = "查询所有方案的五大指标计算结果")
    @GetMapping("/indicator_results")
    public List<EvaluationResultVO> getAllEvaluationResults() {
        return evaluationService.getAllResults();
    }

    /**
     * 获取遍历法的帕累托最优解。
     *
     * @return 帕累托最优解列表。
     */
    @Operation(summary = "获取优化评估的帕累托最优解", description = "返回优化评估法计算出的帕累托最优解")
    @GetMapping("/traversing_results")
    public List<Paretofront> getTraversalParetoOptimalSolutions() {
        return evaluationService.getParetoOptimalSolutions();
    }

    /**
     * 插入新的评估参数。
     *
     * @param parameter 评估参数。
     * @return 插入成功提示信息。
     */
    @Operation(summary = "参数设置", description = "向系统中插入新的评估参数")
    @PostMapping("/parameter")
    public String addParameter(@RequestBody Parameters parameter) {
        parameterService.addParameter(parameter);
        return "Parameters inserted successfully";
    }

    /**
     * 执行NSGA-II算法，返回优化后的个体解集。
     *
     * @return NSGA-II优化解集。
     */
    @Operation(summary = "适用性评估", description = "执行适用性评估算法，返回优化后的个体解集")
    @GetMapping("/nsga2")
    public List<NSGA2ResultVO> evaluateUsingNSGA2() {
        return evaluationService.runNSGA2OptimizationSingle();
    }

    /**
     * 计算系统评估的可信度。
     *
     * @return 系统评估可信度值。
     */
    @Operation(summary = "可信度计算", description = "计算并返回系统评估的可信度值")
    @GetMapping("/reliability")
    public double getSystemReliability() {
        return evaluationService.calculateReliability();
    }
}
