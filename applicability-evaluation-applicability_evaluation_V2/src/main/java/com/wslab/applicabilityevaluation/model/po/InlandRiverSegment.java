package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

/**
 * 
 * @TableName inland_river_segment
 */
@TableName(value ="inland_river_segment")
@Data
public class InlandRiverSegment implements Serializable {
    /**
     * id
     */
    @TableId(type = IdType.AUTO)
    private Integer id;
    /**
     * 航段名
     */
    private String segmentName;

    /**
     * 航段港口
     */
    private String segmentPorts;

    /**
     * 航段长度（km）
     */
    private Integer segmentLength;

    /**
     * 航段复杂度
     */
    private String segmentComplexity;

    /**
     * 沿岸区域排放等级
     */
    private String coastalEmissionLevel;

    /**
     * 平均水深（m）
     */
    private Double averageDepth;

    /**
     * 最大水深（m）
     */
    private Double maxDepth;

    /**
     * 最小水深（m）
     */
    private Double minDepth;

    /**
     * 平均宽度（m）
     */
    private Double averageWidth;

    /**
     * 最大宽度（m）
     */
    private Double maxWidth;

    /**
     * 最小宽度（m）
     */
    private Double minWidth;

    /**
     * 适用船型吨位（大、中、小）
     */
    private String applicableShipTonnage;

    /**
     * 所属水系
     */
    private String belongingWaterSystem;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}