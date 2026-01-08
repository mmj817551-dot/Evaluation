package com.wslab.applicabilityevaluation.service;
import com.wslab.applicabilityevaluation.model.po.*;
/**
 * 安全性评估服务接口，定义安全性指标的计算方法。
 */
public interface SafetyEvaluationService {
    /**
     * 计算安全性指标，基于不同的设备组合。
     *
     * @param powerUnit 动力单元
     * @param gearboxNew 新齿轮箱
     * @param propellerNew 新螺旋桨
     * @param grankShaft 曲轴
     * @param intermediateShaft 中间轴
     * @param sternShaft 尾轴
     * @return 计算后的安全性值
     */
    double calculateSafety(Powerunit powerUnit, GearboxNew gearboxNew, PropellerNew propellerNew,
                           GrankShaft grankShaft, IntermediateShaft intermediateShaft, SternShaft sternShaft);
    /**
     * 计算安全性指标，基于不同的设备组合。
     *
     * @param powerUnit 动力单元
     * @return 计算后的安全性值
     */
    double calculateSafety(Powerunit powerUnit);
}
