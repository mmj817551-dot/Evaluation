package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;


/**
 * 齿轮箱表
 * @TableName gearbox
 */
@TableName(value ="gearbox")
@Data
public class Gearbox implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 齿轮箱型号
     */
    @TableField("齿轮箱型号")
    private String model;

    /**
     * 齿轮箱价格
     */
    @TableField("齿轮箱价格")
    private double price;

    /**
     * 齿轮箱传动比
     */
    @TableField("齿轮箱传动比")
    private String gearRatio;

    /**
     * 齿轮箱扭矩容量
     */
    @TableField("齿轮箱扭矩容量")
    private double torqueCapacity;

    /**
     * 齿轮箱材质
     */
    @TableField("齿轮箱材质")
    private String material;

    /**
     * 齿轮箱噪声等级
     */
    @TableField("齿轮箱噪声等级")
    private String noiseLevel;

    /**
     * 齿轮箱耐久性
     */
    @TableField("齿轮箱耐久性")
    private Integer durability;

    /**
     * 齿轮箱重量
     */
    @TableField("齿轮箱重量")
    private double weight;

    /**
     * 维护周期
     */
    @TableField("维护周期")
    private Integer maintenancePeriod;

    /**
     * 振动等级
     */
    @TableField("振动等级")
    private String vibrationLevel;

    /**
     * 工作温度范围
     */
    @TableField("工作温度范围")
    private String temperatureRange;

    /**
     * 适用水域
     */
    @TableField("适用水域")
    private String applicableWaterArea;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}