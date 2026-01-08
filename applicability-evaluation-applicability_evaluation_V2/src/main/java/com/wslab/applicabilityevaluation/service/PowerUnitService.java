package com.wslab.applicabilityevaluation.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.wslab.applicabilityevaluation.model.po.Powerunit;

import java.util.List;

public interface PowerUnitService{

    // 查询所有动力单元
    List<Powerunit> getAllPowerUnits();

    // 根据ID查询动力单元
    Powerunit getPowerUnitById(Long id);

    // 添加新动力单元
    void addPowerUnit(Powerunit powerUnit);

    // 批量添加新动力单元
    void batchInsert(List<Powerunit> powerUnits);

    // 更新动力单元
    void updatePowerUnit(Powerunit powerUnit);

    // 删除动力单元
    void deletePowerUnit(Long id);
}
