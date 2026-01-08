package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonIgnore;
import lombok.Data;

import java.io.Serializable;

/**
 * 适用性评估结果表
 * @TableName nsga2_result
 */
@TableName(value ="nsga2_result")
@Data
public class Nsga2Result implements Serializable {
    /**
     * 
     */
    @TableId
    private String id;

    /**
     * 经济性指标
     */
    @TableField("economic_value")
    private Double economicValue;

    /**
     * 排放性指标
     */
    @TableField("emission_value")
    private Double emissionValue;

    /**
     * 安全性指标
     */
    @TableField("safety_value")
    private Double safetyValue;

    /**
     * 燃料可供性指标
     */
    @TableField("fuel_availability_value")
    private Double fuelAvailabilityValue;

    /**
     * 技术成熟度指标
     */
    @TableField("technology_maturity_value")
    private Double technologyMaturityValue;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;

    @TableField(exist = false)
    private double normalizedEconomicValue;
    @TableField(exist = false)
    private double normalizedEmissionValue;
    @TableField(exist = false)
    private double normalizedSafetyValue;
    @TableField(exist = false)
    private double normalizedFuelAvailabilityValue;
    @TableField(exist = false)
    private double normalizedTechnologyMaturityValue;
    @TableField(exist = false)
    private double weightedSum;

    // 归一化方法，不改变原始值，而是将归一化结果存储在新的字段中
    public void normalize(double[] maxValues, double[] minValues) {
        this.normalizedEconomicValue = (this.economicValue - minValues[0]) / (maxValues[0] - minValues[0]);
        this.normalizedEmissionValue = (this.emissionValue - minValues[1]) / (maxValues[1] - minValues[1]);
        this.normalizedSafetyValue = (this.safetyValue - minValues[2]) / (maxValues[2] - minValues[2]);
        this.normalizedFuelAvailabilityValue = (this.fuelAvailabilityValue - minValues[3]) / (maxValues[3] - minValues[3]);
        this.normalizedTechnologyMaturityValue = (this.technologyMaturityValue - minValues[4]) / (maxValues[4] - minValues[4]);
    }

    // 加权计算方法
    public void calculateWeightedSum() {
        this.weightedSum = 0.2 * this.normalizedEconomicValue
                + 0.2 * this.normalizedEmissionValue
                + 0.2 * this.normalizedSafetyValue
                + 0.2 * this.normalizedFuelAvailabilityValue
                + 0.2 * this.normalizedTechnologyMaturityValue;
    }
    // 获取加权值
    public double getWeightedSum() {
        return this.weightedSum;
    }
}