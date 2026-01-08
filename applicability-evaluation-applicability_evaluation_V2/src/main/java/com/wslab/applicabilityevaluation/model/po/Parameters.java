package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 用户参数表
 * @TableName parameters
 */
@TableName(value ="parameters")
@Data
public class Parameters implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 水域
     */
    @TableField("水域")
    private String waterArea;

    /**
     * 船型
     */
    @TableField("船型")
    private String shipType;

    /**
     * 船型吨位
     */
    @TableField("船型吨位")
    private double shipTonnage;

    /**
     * 载重吨位
     */
    @TableField("载重吨位")
    private double deadWeightTonnage;

    /**
     * ECA排放区域
     */
    @TableField("ECARegion")
    private String ecaRegion;

    /**
     * 水系
     */
    @TableField("水系")
    private String waterSystem;

    /**
     * 航段
     */
    @TableField("航段")
    private String segment;

    /**
     * 最低航速要求
     */
    @TableField("最低航速要求")
    private String minSpeedRequirement; // 新增字段

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}