package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 动力单元表
 * @TableName powerunit
 */
@Data
@TableName(value ="powerunit")
public class Powerunit implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 动力类别
     */
    @TableField("动力类别")
    private String powerType;

    /**
     * 动力单元型号
     */
    @TableField("动力单元型号")
    private String model;

    /**
     * 动力单元价格
     */
    @TableField("动力单元价格")
    private double price;

    /**
     * 额定功率
     */
    @TableField("额定功率")
    private double ratedPower;

    /**
     * 最低消耗
     */
    @TableField("最低消耗")
    private double minConsumption;

    /**
     * 折价率
     */
    @TableField("折价率")
    private double discountRate;

    /**
     * 燃料价格
     */
    @TableField("燃料价格")
    private double fuelPrice;

    /**
     * 故障率
     */
    @TableField("故障率")
    private double failureRate;

    /**
     * 长
     */
    @TableField("长")
    private Integer length;

    /**
     * 宽
     */
    @TableField("宽")
    private Integer width;

    /**
     * 高
     */
    @TableField("高")
    private Integer height;

    /**
     * 质量
     */
    @TableField("质量")
    private double weight;

    /**
     * 大修期
     */
    @TableField("大修期")
    private Integer overhaulPeriod;

    /**
     * 大修价格
     */
    @TableField("大修价格")
    private double majorOverhaulPrice;

    /**
     * 小修价格
     */
    @TableField("小修价格")
    private double minorOverhaulPrice;

    /**
     * 成熟度
     */
    @TableField("成熟度")
    private double maturity;

    /**
     * 碳转换系数
     */
    @TableField("碳转换系数")
    private double carbonConversionFactor;

    /**
     * 使用年限
     */
    @TableField("使用年限")
    private Integer serviceLife;

    /**
     * 适用水域
     */
    @TableField("适用水域")
    private String applicableWaterArea;
    /**
     * 燃料类型
     */
    @TableField("燃料类型")
    private String fuelType;

    /**
     * 燃料数量
     */
    @TableField("燃料数量")
    private String fuelQuantity;

    /**
     * 适用船型
     */
    @TableField("适用船型")
    private String applicableShipType;

    /**
     * 适用船吨位
     */
    @TableField("适用船型吨位")
    private String applicableShipTonnage;

    /**
     * 主机数量
     */
    @TableField("主机数量")
    private String numEngines;

    /**
     * 动力系统
     */
    @TableField("动力系统")
    private String powerSystem;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}