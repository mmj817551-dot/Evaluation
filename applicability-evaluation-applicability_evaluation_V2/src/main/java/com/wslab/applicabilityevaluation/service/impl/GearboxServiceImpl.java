package com.wslab.applicabilityevaluation.service.impl;
import com.wslab.applicabilityevaluation.mapper.GearboxMapper;
import com.wslab.applicabilityevaluation.model.po.Gearbox;
import com.wslab.applicabilityevaluation.service.GearboxService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class GearboxServiceImpl implements GearboxService {

    @Autowired
    private GearboxMapper gearboxMapper;

    @Override
    // 获取所有齿轮箱记录
    public List<Gearbox> getAllGearboxes() {
        return gearboxMapper.findAll();
    }

    @Override
    // 根据ID获取指定齿轮箱记录
    public Gearbox getGearboxById(Long id) {
        return gearboxMapper.findById(id);
    }

    @Override
    // 添加新的齿轮箱记录
    public void addGearbox(Gearbox gearbox) {
        gearboxMapper.insert(gearbox);
    }

    @Override
    // 更新指定的齿轮箱记录
    public void updateGearbox(Gearbox gearbox) {
        gearboxMapper.update(gearbox);
    }

    @Override
    // 删除指定ID的齿轮箱记录
    public void deleteGearbox(Long id) {
        gearboxMapper.delete(id);
    }

    @Override
    // 批量插入齿轮箱记录
    public void batchInsert(List<Gearbox> gearboxes) {
        gearboxMapper.batchInsert(gearboxes);
    }
}
