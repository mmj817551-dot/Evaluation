package com.wslab.applicabilityevaluation.service;
import com.wslab.applicabilityevaluation.model.po.*;
/**
 * 燃料可供性评估服务接口，定义燃料可供性指标的计算方法。
 */
public interface FuelAvailabilityEvaluationService {
    /**
     * 计算燃料可供性指标，基于不同的设备组合。
     *
     * @param powerUnit 动力单元
     * @param gearboxNew 新齿轮箱
     * @param propellerNew 新螺旋桨
     * @param grankShaft 曲轴
     * @param intermediateShaft 中间轴
     * @param sternShaft 尾轴
     * @return 计算后的燃料可供性值
     */
    double calculateFuelAvailability(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew,
                                     GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft);
    /**
     * 计算燃料可供性指标。
     *
     * @param powerUnit 动力单元
     * @return 计算后的燃料可供性值
     */
    double calculateFuelAvailability(Powerunit powerUnit);

    /**
     * 计算燃料可供性指标v2版本
     *
     * @param powerUnit 动力单元
     * @return 计算后的燃料可供性值
     */
    double calculateFuelAvailabilityV2(Powerunit powerUnit);
}
