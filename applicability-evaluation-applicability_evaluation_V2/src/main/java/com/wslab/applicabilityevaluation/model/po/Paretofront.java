package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 遍历法评估结果表
 * @TableName paretofront
 */
@TableName(value ="paretofront")
@Data
public class Paretofront implements Serializable {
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


    // 新增字段，用于存储归一化后的值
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
    /**
     * 默认构造函数
     */
    public Paretofront() {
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
    public Paretofront(String id, double economicValue, double emissionValue, double safetyValue,
                       double fuelAvailabilityValue, double technologyMaturityValue) {
        this.id = id;
        this.economicValue = economicValue;
        this.emissionValue = emissionValue;
        this.safetyValue = safetyValue;
        this.fuelAvailabilityValue = fuelAvailabilityValue;
        this.technologyMaturityValue = technologyMaturityValue;
    }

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