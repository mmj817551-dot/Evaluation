package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * 中间轴数据表
 * @TableName intermediate_shaft_data_table
 */
@TableName(value ="intermediate_shaft_data_table")
@Data
public class IntermediateShaft implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 中间轴型号
     */
    private String model;

    /**
     * 直径 (mm)
     */
    private Double diameter;

    /**
     * 长度 (mm)
     */
    private Double length;

    /**
     * 材质
     */
    private String material;

    /**
     * 扭矩容量 (Nm)
     */
    private Double maxTorque;

    /**
     * 转速 (rpm)
     */
    private Double speed;

    /**
     * 轴颈直径 (mm)
     */
    private Double journalDiameter;

    /**
     * 法兰规格
     */
    private String flangeSpecification;

    /**
     * 键槽和键 (mm)
     */
    private String keySlotAndKey;

    /**
     * 表面粗糙度 (μm)
     */
    private String surfaceRoughness;

    /**
     * 跳动量 (mm)
     */
    private Double runout;

    /**
     * 圆柱度 (mm)
     */
    private Double cylindricity;

    /**
     * 圆度 (mm)
     */
    private Double roundness;

    /**
     * 耐久性 (h)
     */
    private Double durability;

    /**
     * 噪声等级 (dB)
     */
    private Double noiseLevel;

    /**
     * 振动等级
     */
    private String vibrationLevel;

    /**
     * 工作温度范围
     */
    private String temperatureRange;

    /**
     * 维护周期 (年)
     */
    private Double maintenancePeriod;

    /**
     * 适用水域
     */
    private String applicableWaterArea;

    /**
     * 维护成本 (USD/year)
     */
    private Double maintenancePrice;

    /**
     * 适用动力系统
     */
    private String applicablePowerSystem;

    /**
     * 输入功率 (kW)
     */
    private Double inputPower;

    /**
     * 输出功率 (kW)
     */
    private Double outputPower;

    /**
     * 传动比
     */
    private String transmissionRatio;

    /**
     * 重量 (kg)
     */
    private Double weight;

    /**
     * 润滑方式
     */
    private String lubricationMethod;

    /**
     * 连接方式
     */
    private String connectionMethod;

    /**
     * 防护措施
     */
    private String protectiveMeasures;

    /**
     * 认证和标准
     */
    private String certificationAndStandards;

    /**
     * 价格 (USD)
     */
    private Double price;

    /**
     * 制造商
     */
    private String manufacturer;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}