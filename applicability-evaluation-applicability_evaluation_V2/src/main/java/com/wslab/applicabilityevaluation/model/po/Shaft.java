package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;


/**
 * 轴表
 * @TableName shaft
 */
@TableName(value ="shaft")
@Data
public class Shaft implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 轴型号
     */
    @TableField("轴型号")
    private String model;

    /**
     * 轴价格
     */
    @TableField("轴价格")
    private double price;

    /**
     * 轴长度(mm)
     */
    @TableField("轴长度")
    private double length;

    /**
     * 轴直径(mm)
     */
    @TableField("轴直径")
    private double diameter;

    /**
     * 轴材质
     */
    @TableField("轴材质")
    private String material;

    /**
     * 轴最大扭矩
     */
    @TableField("轴最大扭矩")
    private double maxTorque;

    /**
     * 轴疲劳寿命
     */
    @TableField("轴疲劳寿命")
    private Integer fatigueLife;

    /**
     * 轴重量
     */
    @TableField("轴重量")
    private double weight;

    /**
     * 轴防腐处理
     */
    @TableField("轴防腐处理")
    private String antiCorrosion;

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