package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.util.Date;
import lombok.Data;

/**
 * 排放等级表
 * @TableName emission_level
 */
@TableName(value ="emission_level")
@Data
public class EmissionLevel implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * pk
     */
    private Long level_id;

    /**
     * 等级
     */
    private String level;

    /**
     * 要求
     */
    private String request;

    /**
     * 实施日期
     */
    private Date implementationData;

    /**
     * FK-适用水域
     */
    private Long applicableWaterArea_id;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}