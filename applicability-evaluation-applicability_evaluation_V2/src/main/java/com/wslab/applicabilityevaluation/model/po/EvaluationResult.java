package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 指标计算结果表
 * @TableName evaluation_result
 */
@TableName(value ="evaluation_result")
@Data
public class EvaluationResult implements Serializable {
    /**
     * 
     */
    @TableId
    private String id;

    /**
     * 经济性指标
     */
    @TableField("economic_value")
    private double economicValue;

    /**
     * 排放性指标
     */
    @TableField("emission_value")
    private double emissionValue;

    /**
     * 安全性指标
     */
    @TableField("safety_value")
    private double safetyValue;

    /**
     * 燃料可供性指标
     */
    @TableField("fuel_availability_value")
    private double fuelAvailabilityValue;

    /**
     * 技术成熟度指标
     */
    @TableField("technology_maturity_value")
    private double technologyMaturityValue;


    @TableField(exist = false)
    private static final long serialVersionUID = 1L;

    /**
     * 默认构造函数
     */
    public EvaluationResult() {
    }

    /**
     * 带参构造函数，初始化所有评估指标的值和ID。
     * @param id 唯一标识
     * @param economicValue 经济性值
     * @param emissionValue 排放性值
     * @param safetyValue 安全性值
     * @param fuelAvailabilityValue 燃料可供性值
     * @param technologyMaturityValue 技术成熟度值
     */
    public EvaluationResult(String id, double economicValue, double emissionValue, double safetyValue,
                            double fuelAvailabilityValue, double technologyMaturityValue) {
        this.id = id;
        this.economicValue = economicValue;
        this.emissionValue = emissionValue;
        this.safetyValue = safetyValue;
        this.fuelAvailabilityValue = fuelAvailabilityValue;
        this.technologyMaturityValue = technologyMaturityValue;
    }
}