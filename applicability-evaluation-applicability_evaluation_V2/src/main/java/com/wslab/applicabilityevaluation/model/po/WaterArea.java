package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.math.BigDecimal;
import lombok.Data;

/**
 * 水域表
 * @TableName water_area
 */
@TableName(value ="water_area")
@Data
public class WaterArea implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 水域名称
     */
    private String waterAreaName;

    /**
     * 航区等级
     */
    private String levelOfNavigationArea;

    /**
     * 航区最小弯曲半径
     */
    private BigDecimal minimumBendingRadiusOfNavigationArea;

    /**
     * 平均水深
     */
    private BigDecimal averageWaterDepth;

    /**
     * 最大水深
     */
    private BigDecimal maximumWaterDepth;

    /**
     * 最小水深
     */
    private BigDecimal minimumWaterDepth;

    /**
     * 岛屿数量
     */
    private Integer numberOfIslands;

    /**
     * 水域长度
     */
    private BigDecimal waterLength;

    /**
     * 平均宽度
     */
    private BigDecimal averageWidth;

    /**
     * 最大宽度
     */
    private BigDecimal maximumWidth;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}