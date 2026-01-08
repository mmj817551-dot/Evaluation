package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.mapper.*;
import com.wslab.applicabilityevaluation.model.po.Powerunit;
import com.wslab.applicabilityevaluation.service.PowerUnitService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PowerUnitServiceImpl implements PowerUnitService {

    @Autowired
    private PowerUnitMapper powerUnitMapper;

    // 查询所有动力单元
    @Override
    public List<Powerunit> getAllPowerUnits() {
        return powerUnitMapper.findAll();
    }

    // 根据ID查询动力单元
    @Override
    public Powerunit getPowerUnitById(Long id) {
        return powerUnitMapper.findById(id);
    }

    // 添加新动力单元
    @Override
    public void addPowerUnit(Powerunit powerUnit) {
        powerUnitMapper.insert(powerUnit);
    }

    // 批量添加新动力单元
    @Override
    public void batchInsert(List<Powerunit> powerUnits) {
        powerUnitMapper.batchInsert(powerUnits);
    }

    // 更新动力单元
    @Override
    public void updatePowerUnit(Powerunit powerUnit) {
        powerUnitMapper.update(powerUnit);
    }

    // 删除动力单元
    @Override
    public void deletePowerUnit(Long id) {
        powerUnitMapper.delete(id);
    }
}
