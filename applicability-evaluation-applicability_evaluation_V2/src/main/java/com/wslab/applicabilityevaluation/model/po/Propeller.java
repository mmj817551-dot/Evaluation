package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;


/**
 * 螺旋桨表
 * @TableName propeller
 */
@TableName(value ="propeller")
@Data
public class Propeller implements Serializable {
    /**
     * 主键
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 螺旋桨型号
     */
    @TableField("螺旋桨型号")
    private String model;

    /**
     * 螺旋桨价格 (元)
     */
    @TableField("螺旋桨价格")
    private double price;

    /**
     * 螺旋桨推进类型
     */
    @TableField("螺旋桨推进类型")
    private String propulsionType;

    /**
     * 螺旋桨材质
     */
    @TableField("螺旋桨材质")
    private String material;

    /**
     * 螺旋桨直径 (mm)
     */
    @TableField("螺旋桨直径")
    private double diameter;

    /**
     * 螺旋桨叶片数
     */
    @TableField("螺旋桨叶片数")
    private Integer bladeCount;

    /**
     * 螺旋桨叶片角度 (度)
     */
    @TableField("螺旋桨叶片角度")
    private double bladeAngle;

    /**
     * 螺旋桨推力 (kN)
     */
    @TableField("螺旋桨推力")
    private double thrust;

    /**
     * 螺旋桨效率
     */
    @TableField("螺旋桨效率")
    private double efficiency;

    /**
     * 螺旋桨重量 (kg)
     */
    @TableField("螺旋桨重量")
    private double weight;

    /**
     * 螺旋桨防腐处理 (是/否)
     */
    @TableField("螺旋桨防腐处理")
    private String antiCorrosion;

    /**
     * 维护周期 (h)
     */
    @TableField("维护周期")
    private Integer maintenancePeriod;

    /**
     * 振动等级 (高/中/低)
     */
    @TableField("振动等级")
    private String vibrationLevel;

    /**
     * 工作温度范围 (℃)
     */
    @TableField("工作温度范围")
    private String temperatureRange;

    /**
     * 适用水域 (内河/沿海/远洋)
     */
    @TableField("适用水域")
    private String applicableWaterArea;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}