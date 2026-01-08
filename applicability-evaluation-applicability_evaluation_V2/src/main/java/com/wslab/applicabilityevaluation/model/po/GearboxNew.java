package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * 齿轮箱数据表
 * @TableName gearbox_data_table
 */
@TableName(value ="gearbox_data_table")
@Data
public class GearboxNew implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 齿轮箱型号
     */
    private String model;

    /**
     * 齿轮箱价格(美元)
     */
    private Double price;

    /**
     * 齿轮箱传动比
     */
    private String gearRatio;

    /**
     * 齿轮箱扭矩容量(Nm)
     */
    private Double torqueCapacity;

    /**
     * 齿轮箱材质
     */
    private String material;

    /**
     * 齿轮箱噪声等级
     */
    private String noiseLevel;

    /**
     * 齿轮箱耐久性(h)
     */
    private Double durability;

    /**
     * 齿轮箱重量(kg)
     */
    private Double weight;

    /**
     * 维护周期(年)
     */
    private Double maintenancePeriod;

    /**
     * 振动等级
     */
    private String vibrationLevel;

    /**
     * 工作温度范围
     */
    private String temperatureRange;

    /**
     * 适用水域
     */
    private String applicableWaterArea;

    /**
     * 维护成本(美元)
     */
    private Double maintenancePrice;

    /**
     * 适用动力系统
     */
    private String applicablePowerSystem;

    /**
     * 输入功率(kW)
     */
    private Double inputPower;

    /**
     * 输出功率(kW)
     */
    private Double outPower;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}