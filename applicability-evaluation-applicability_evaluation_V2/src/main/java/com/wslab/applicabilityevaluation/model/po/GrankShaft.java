package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * 曲轴数据表
 * @TableName grank_shaft_data_table
 */
@TableName(value ="grank_shaft_data_table")
@Data
public class GrankShaft implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 曲轴型号
     */
    private String model;

    /**
     * 轴价格(美元)
     */
    private Double price;

    /**
     * 轴长度(mm)
     */
    private Double length;

    /**
     * 轴直径(mm)
     */
    private Double diameter;

    /**
     * 轴材质
     */
    private String material;

    /**
     * 轴最大扭矩(Nm)
     */
    private Double maxTorque;

    /**
     * 轴疲劳寿命(h)
     */
    private Double fatigueLife;

    /**
     * 轴重量(kg)
     */
    private Double weight;

    /**
     * 轴防腐处理
     */
    private String antiCorrosion;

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
     * 维护成本(美元/年)
     */
    private Double maintenancePrice;

    /**
     * 适用船型
     */
    private String applicableShipType;

    /**
     * 主机功率(kW)
     */
    private Double mainEnginePower;

    /**
     * 转速(rpm)
     */
    private Double speed;

    /**
     * 制造商
     */
    private String manufacturer;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}