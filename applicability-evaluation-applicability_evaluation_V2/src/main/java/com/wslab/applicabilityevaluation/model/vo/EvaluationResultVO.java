package com.wslab.applicabilityevaluation.model.vo;

import lombok.Data;

@Data
public class EvaluationResultVO {
    private String id;                       // 组合后的唯一标识符
    private String powerUnitModel;            //动力系统型号
    private String propellerModel;            //螺旋桨型号
    //private String shaftModel;                //轴型号
    private String gearboxModel;              //螺旋桨型号
    private String grankShaftModel;           //曲轴型号
    private String intermediateShaftModel;    //中间轴型号
    private String sternShaftModel;           //尾轴型号
}
