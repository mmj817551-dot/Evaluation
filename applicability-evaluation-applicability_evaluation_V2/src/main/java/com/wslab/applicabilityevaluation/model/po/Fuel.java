package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 燃料表
 * @TableName fuel
 */
@TableName(value ="fuel")
@Data
public class Fuel implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 燃料种类
     */
    @TableField("fuel_type")
    private String fuelType;  // 燃料类型，如柴油、LNG、氢能等

    /**
     * 燃料价格
     */
    @TableField("fuel_price")
    private double fuelPrice; // 燃料价格，单位可以是每升、每公斤或每千瓦时


    /**
     * 新造船舶占比权重
     */
    private double newShipRatio;


    /**
     * 年增长率权重
     */
    private double annualGrowthRate;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;

    //无参构造
    public Fuel(){
    }
    // 构造函数
    public Fuel(String fuelType, double fuelPrice) {
        this.fuelType = fuelType;
        this.fuelPrice = fuelPrice;
    }
}