package com.wslab.applicabilityevaluation.service.impl;

import com.wslab.applicabilityevaluation.mapper.ShaftMapper;
import com.wslab.applicabilityevaluation.model.po.Shaft;
import com.wslab.applicabilityevaluation.service.ShaftService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 轴系相关操作的服务实现类。
 */
@Service
public class ShaftServiceImpl implements ShaftService {

    @Autowired
    private ShaftMapper shaftMapper;

    @Override
    public List<Shaft> getAllShafts() {
        return shaftMapper.findAll();
    }

    @Override
    public Shaft getShaftById(Long id) {
        return shaftMapper.findById(id);
    }

    @Override
    public void addShaft(Shaft shaft) {
        shaftMapper.insert(shaft);
    }

    @Override
    public void updateShaft(Shaft shaft) {
        shaftMapper.update(shaft);
    }

    @Override
    public void deleteShaft(Long id) {
        shaftMapper.delete(id);
    }

    @Override
    public void batchInsert(List<Shaft> shafts) {
        shaftMapper.batchInsert(shafts);
    }

}
