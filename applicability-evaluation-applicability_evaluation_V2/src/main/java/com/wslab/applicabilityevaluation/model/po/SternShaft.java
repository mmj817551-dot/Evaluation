package com.wslab.applicabilityevaluation.model.po;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * 尾轴数据表
 * @TableName stern_shaft_data_table
 */
@TableName(value ="stern_shaft_data_table")
@Data
public class SternShaft implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 尾轴型号
     */
    private String tailShaftModel;

    /**
     * 直径 (mm)
     */
    private Double diameter;

    /**
     * 长度 (mm)
     */
    private Double length;

    /**
     * 材料
     */
    private String material;

    /**
     * 表面处理
     */
    private String surfaceTreatment;

    /**
     * 轴承类型
     */
    private String bearingType;

    /**
     * 轴承位置
     */
    private String bearingPosition;

    /**
     * 润滑方式
     */
    private String lubricationMethod;

    /**
     * 密封方式
     */
    private String sealingMethod;

    /**
     * 连接方式
     */
    private String connectionMethod;

    /**
     * 最大扭矩 (Nm)
     */
    private Double maxTorque;

    /**
     * 最大转速 (rpm)
     */
    private Double maxSpeed;

    /**
     * 许用应力 (MPa)
     */
    private Double allowableStress;

    /**
     * 疲劳强度 (MPa)
     */
    private Double fatigueStrength;

    /**
     * 抗腐蚀性能
     */
    private String corrosionResistance;

    /**
     * 温度范围 (°C)
     */
    private String temperatureRange;

    /**
     * 公差要求 (mm)
     */
    private String toleranceRequirement;

    /**
     * 质量 (kg)
     */
    private Double weight;

    /**
     * 生产厂家
     */
    private String manufacturer;

    /**
     * 认证标准
     */
    private String certificationStandard;

    /**
     * 价格 (USD)
     */
    private Double price;

    /**
     * 维护周期 (年)
     */
    private Double maintenanceInterval;

    /**
     * 维护成本 (USD/year)
     */
    private Double maintenancePrice;

    /**
     * 适用水域
     */
    private String applicableWaterArea;

    /**
     * 适用动力系统
     */
    private String applicablePowerSystem;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}