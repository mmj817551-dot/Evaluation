package com.wslab.applicabilityevaluation.model.po;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.math.BigDecimal;
import lombok.Data;

/**
 * 港口表
 * TableName harbour
 */
@TableName(value ="harbour")
@Data
public class Harbour implements Serializable {
    /**
     * 
     */
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 港口名称
     */
    private String harbourName;

    /**
     * 港口代码
     */
    private String harbourCode;

    /**
     * 所属国家
     */
    private String country;

    /**
     * longitude
     */
    private BigDecimal longitude;

    /**
     * 磁差
     */
    private BigDecimal magneticVariation;

    /**
     * 出入境点
     */
    private String entryAndExitPoint;

    /**
     * 对外公布
     */
    private Integer publiclyAnnounced;

    /**
     * 纬度
     */
    private BigDecimal latitude;

    @TableField(exist = false)
    private static final long serialVersionUID = 1L;
}