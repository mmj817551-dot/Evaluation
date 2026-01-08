package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * 螺旋桨数据表

 * @TableName propeller_data_table
 */
@TableName(value ="propeller_data_table")
@Data
public class PropellerNew implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 螺旋桨型号
     */
    private String model;

    /**
     * 螺旋桨价格(美元)
     */
    private Double price;

    /**
     * 螺旋桨推进类型
     */
    private String propulsionType;

    /**
     * 螺旋桨材质
     */
    private String material;

    /**
     * 螺旋桨直径(mm)
     */
    private Double diameter;

    /**
     * 螺旋桨叶片数
     */
    private Integer bladeCount;

    /**
     * 螺旋桨叶片角度
     */
    private String bladeAngle;

    /**
     * 螺旋桨推力(N)
     */
    private Integer thrust;

    /**
     * 螺旋桨效率
     */
    private Double efficiency;

    /**
     * 螺旋桨重量
     */
    private Double weight;

    /**
     * 螺旋桨防腐处理
     */
    private String antiCorrosion;

    /**
     * 维护周期(年)
     */
    private Integer maintenancePeriod;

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
     * 维护成本( 美元)
     */
    private Double maintenancePrice;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}