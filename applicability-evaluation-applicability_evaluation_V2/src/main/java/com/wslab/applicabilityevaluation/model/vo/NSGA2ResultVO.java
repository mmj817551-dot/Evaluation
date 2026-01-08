package com.wslab.applicabilityevaluation.model.vo;

import lombok.Data;

@Data
public class NSGA2ResultVO {
    private String id;                       // 组合后的唯一标识符
    private double economicValue;            // 经济性
    private double emissionValue;            // 排放性
    private double safetyValue;              // 安全性
    private double fuelAvailabilityValue;    // 燃料可供性
    private double technologyMaturityValue;  // 技术成熟度
    private String powerType;                // 动力类别
    private String fuelType;                 // 燃料类型
    private String model;                    // 型号
    private double ratedPower;               // 额定功率
    private String propulsionType;           // 螺旋桨推进型式
    private String powerUnitModel;            //动力系统型号
    private String propellerModel;            //螺旋桨型号
    //private String shaftModel;                //轴型号
    private String gearboxModel;              //齿轮箱型号
    private String grankShaftModel;        //曲轴型号
    private String intermediateShaftModel; //中间轴型号
    private String sternShaftModel;  //尾轴型号
    private String powerSystem;  //动力系统

    private String message; // 添加消息字段
}

