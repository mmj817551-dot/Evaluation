package com.wslab.applicabilityevaluation.model.dto;
import com.fasterxml.jackson.annotation.JsonIgnore;
import lombok.Data;
import lombok.Getter;

import java.util.List;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicReference;

@Data
public class Individual {
    private String id;  // 新增的ID字段，用于唯一标识个体
    // 五大评估指标
    private double economicValue;              // 经济性
    private double emissionValue;              // 排放性
    private double safetyValue;                // 安全性
    private double fuelAvailabilityValue;      // 燃料可供性
    private double technologyMaturityValue;    // 技术成熟度
    // 物理组件ID
    private int engineId;     // 动力装置ID
    private int gearboxId;    // 齿轮箱ID
    private int grankShaftId; //曲轴ID
    private int intermediateShaftId; //中间轴ID
    private int sternShaftId; //尾轴ID
    private int propellerId;  // 螺旋桨ID
    // 新增字段，用于存储归一化后的值
    private double normalizedEconomicValue;
    private double normalizedEmissionValue;
    private double normalizedSafetyValue;
    private double normalizedFuelAvailabilityValue;
    private double normalizedTechnologyMaturityValue;
    // 加权计算结果
    private double weightedSum;
    public int dominatedCount;  // 被其他个体支配的计数
    public List<Individual> dominates;  // 支配的其他个体
    public int rank;  // 帕累托等级
    private boolean isSingleComponent; // 标志位：是否为单一组件场景
    //
    // 适应度数组，用于 NSGA-II 计算
    @Getter
    private double[] fitness;
    private final AtomicReference<double[]> fitnessRef = new AtomicReference<>();

    public Individual(int engineId, int gearboxId, int grankShaftId,int intermediateShaftId,int sternShaftId, int propellerId) {
        this.engineId = engineId;
        this.gearboxId = gearboxId;
        this.propellerId = propellerId;
        this.grankShaftId = grankShaftId;
        this.intermediateShaftId = intermediateShaftId;
        this.sternShaftId = sternShaftId;
        // 初始化评估指标
        this.economicValue = Math.random() * 100;
        this.emissionValue = Math.random() * 100;
        this.safetyValue = Math.random() * 100;
        this.fuelAvailabilityValue = Math.random() * 100;
        this.technologyMaturityValue = Math.random() * 100;
        this.isSingleComponent = false;
        this.updateFitness();
    }
    public Individual(int engineId) {
        this.engineId = engineId;
        this.gearboxId = 0; // 显式初始化
        this.grankShaftId = 0; // 显式初始化
        this.intermediateShaftId = 0; // 显式初始化
        this.sternShaftId = 0; // 显式初始化
        this.propellerId = 0; // 显式初始化
        // 初始化评估指标
        this.economicValue = Math.random() * 100;
        this.emissionValue = Math.random() * 100;
        this.safetyValue = Math.random() * 100;
        this.fuelAvailabilityValue = Math.random() * 100;
        this.technologyMaturityValue = Math.random() * 100;
        this.isSingleComponent = true; // 单一组件场景
        this.updateFitness();
    }
    // 无参构造函数
    public Individual() {
        // 初始化默认值
        this.engineId = 0;
        this.gearboxId = 0;
        this.propellerId = 0;
        this.grankShaftId = 0;
        this.intermediateShaftId = 0;
        this.sternShaftId = 0;
        this.economicValue = 0.0;
        this.emissionValue = 0.0;
        this.safetyValue = 0.0;
        this.fuelAvailabilityValue = 0.0;
        this.technologyMaturityValue = 0.0;
        this.isSingleComponent = false;
        this.fitness = new double[5]; // 初始化空数组
    }

    // 更新适应度数组
    public void updateFitness() {
        this.fitness = new double[]{economicValue, emissionValue, safetyValue, fuelAvailabilityValue, technologyMaturityValue};
    }

    // 十进制二进制相关操作
    @JsonIgnore
    public String getEngineIdBinary() {
        return Integer.toBinaryString(this.engineId);
    }

    @JsonIgnore
    public String getGearboxIdBinary() {return Integer.toBinaryString(this.gearboxId);}
    @JsonIgnore
    public String getGrankShaftIdBinary() {
        return Integer.toBinaryString(this.grankShaftId);
    }
    @JsonIgnore
    public String getIntermediateIdBinary() {
        return Integer.toBinaryString(this.intermediateShaftId);
    }
    @JsonIgnore
    public String getSternShaftIdBinary() {
        return Integer.toBinaryString(this.sternShaftId);
    }
    @JsonIgnore
    public String getPropellerIdBinary() {
        return Integer.toBinaryString(this.propellerId);
    }

    public void setEngineIdFromBinary(String binary) {
        this.engineId = Integer.parseInt(binary, 2);
    }

    public void setGearboxIdFromBinary(String binary) {
        this.gearboxId = Integer.parseInt(binary, 2);
    }

    public void setGrankShaftIdFromBinary(String binary) {
        this.grankShaftId = Integer.parseInt(binary, 2);
    }

    public void setIntermediateIdFromBinary(String binary) {
        this.intermediateShaftId = Integer.parseInt(binary, 2);
    }

    public void setSternShaftIdFromBinary(String binary) {
        this.sternShaftId = Integer.parseInt(binary, 2);
    }

    public void setPropellerIdFromBinary(String binary) {
        this.propellerId = Integer.parseInt(binary, 2);
    }


    // 五大评估指标的 Getters and Setters
    public double getEconomicValue() { return economicValue; }
    public void setEconomicValue(double economicValue) { this.economicValue = economicValue; updateFitness(); }

    public double getEmissionValue() { return emissionValue; }
    public void setEmissionValue(double emissionValue) { this.emissionValue = emissionValue; updateFitness(); }

    public double getSafetyValue() { return safetyValue; }
    public void setSafetyValue(double safetyValue) { this.safetyValue = safetyValue; updateFitness(); }

    public double getFuelAvailabilityValue() { return fuelAvailabilityValue; }
    public void setFuelAvailabilityValue(double fuelAvailabilityValue) { this.fuelAvailabilityValue = fuelAvailabilityValue; updateFitness(); }

    public double getTechnologyMaturityValue() { return technologyMaturityValue; }
    public void setTechnologyMaturityValue(double technologyMaturityValue) { this.technologyMaturityValue = technologyMaturityValue; updateFitness(); }

    public synchronized void setFitness(double[] fitness) {
        if (fitness.length == 5) {
            this.fitness = fitness;
            this.economicValue = fitness[0];
            this.emissionValue = fitness[1];
            this.safetyValue = fitness[2];
            this.fuelAvailabilityValue = fitness[3];
            this.technologyMaturityValue = fitness[4];
        } else {
            throw new IllegalArgumentException("Fitness array must contain exactly 5 elements.");
        }
    }

    public int getRank() {
        return this.rank;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Individual that = (Individual) o;
        if (isSingleComponent) {
            return engineId == that.engineId; // 单一组件场景：仅比较 engineId
        } else {
            return engineId == that.engineId &&
                    gearboxId == that.gearboxId &&
                    grankShaftId == that.grankShaftId &&
                    intermediateShaftId == that.intermediateShaftId &&
                    sternShaftId == that.sternShaftId &&
                    propellerId == that.propellerId; // 6 个组件场景：比较所有组件 ID
        }
    }

    @Override
    public int hashCode() {
        if (isSingleComponent) {
            return Objects.hash(engineId); // 单一组件场景：仅基于 engineId
        } else {
            return Objects.hash(engineId, gearboxId, grankShaftId, intermediateShaftId, sternShaftId, propellerId); // 6 个组件场景：基于所有组件 ID
        }
    }

    @Override
    public String toString() {
        if(isSingleComponent){
            return "Individual {" +
                    " id =" + "PU" + engineId +
                    '}';
        }
        else{
            return "Individual {" +
                    " id =" + "PU" + engineId + "-GB" + gearboxId + "-PR" + propellerId + "-GS" + grankShaftId + "-IS" +intermediateShaftId +"-SS" +sternShaftId +
                    '}';
        }
    }
}
