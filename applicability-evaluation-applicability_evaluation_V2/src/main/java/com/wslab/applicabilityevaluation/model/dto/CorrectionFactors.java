package com.wslab.applicabilityevaluation.model.dto;
/**
 * CorrectionFactors类用于封装各种修正系数。
 */
public class CorrectionFactors {

    private double specialDesignCorrectionFactor;   // 补偿船舶特殊设计因素的修正系数 (fj)
    private double capacityCorrectionFactor;        // 对载运能力的修正系数 (fi)
    private double cargoHoldCorrectionFactor;       // 舱容量修正系数 (fc)
    private double seaStateCorrectionFactor;        // 船舶在波高、波频和风速的代表性海况下的航速降低的无量纲系数 (fw)
    private double cargoHandlingCorrectionFactor;   // 具有起重机或其他起货设备的杂货船用于补偿船舶载重吨损失的系数 (fl)
    private double iceStrengtheningCorrectionFactor; // 冰区加强船舶修正系数 (fm)
    // 构造函数
    public CorrectionFactors(double specialDesignCorrectionFactor, double capacityCorrectionFactor,
                             double cargoHoldCorrectionFactor, double seaStateCorrectionFactor,
                             double cargoHandlingCorrectionFactor, double iceStrengtheningCorrectionFactor) {
        this.specialDesignCorrectionFactor = specialDesignCorrectionFactor;
        this.capacityCorrectionFactor = capacityCorrectionFactor;
        this.cargoHoldCorrectionFactor = cargoHoldCorrectionFactor;
        this.seaStateCorrectionFactor = seaStateCorrectionFactor;
        this.cargoHandlingCorrectionFactor = cargoHandlingCorrectionFactor;
        this.iceStrengtheningCorrectionFactor = iceStrengtheningCorrectionFactor;
    }

    // Getters and Setters

    public double getSpecialDesignCorrectionFactor() {
        return specialDesignCorrectionFactor;
    }

    public void setSpecialDesignCorrectionFactor(double specialDesignCorrectionFactor) {
        this.specialDesignCorrectionFactor = specialDesignCorrectionFactor;
    }

    public double getCapacityCorrectionFactor() {
        return capacityCorrectionFactor;
    }

    public void setCapacityCorrectionFactor(double capacityCorrectionFactor) {
        this.capacityCorrectionFactor = capacityCorrectionFactor;
    }

    public double getCargoHoldCorrectionFactor() {
        return cargoHoldCorrectionFactor;
    }

    public void setCargoHoldCorrectionFactor(double cargoHoldCorrectionFactor) {
        this.cargoHoldCorrectionFactor = cargoHoldCorrectionFactor;
    }

    public double getSeaStateCorrectionFactor() {
        return seaStateCorrectionFactor;
    }

    public void setSeaStateCorrectionFactor(double seaStateCorrectionFactor) {
        this.seaStateCorrectionFactor = seaStateCorrectionFactor;
    }

    public double getCargoHandlingCorrectionFactor() {
        return cargoHandlingCorrectionFactor;
    }

    public void setCargoHandlingCorrectionFactor(double cargoHandlingCorrectionFactor) {
        this.cargoHandlingCorrectionFactor = cargoHandlingCorrectionFactor;
    }

    public double getIceStrengtheningCorrectionFactor() {
        return iceStrengtheningCorrectionFactor;
    }

    public void setIceStrengtheningCorrectionFactor(double iceStrengtheningCorrectionFactor) {
        this.iceStrengtheningCorrectionFactor = iceStrengtheningCorrectionFactor;
    }
}
