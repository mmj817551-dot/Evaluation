package com.wslab.applicabilityevaluation.service.impl;

import com.wslab.applicabilityevaluation.mapper.PropellerMapper;
import com.wslab.applicabilityevaluation.model.po.Propeller;
import com.wslab.applicabilityevaluation.service.PropellerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PropellerServiceImpl implements PropellerService {

    @Autowired
    private PropellerMapper propellerMapper;

    @Override
    public List<Propeller> getAllPropellers() {
        return propellerMapper.findAll();
    }

    @Override
    public Propeller getPropellerById(Long id) {
        return propellerMapper.findById(id);
    }

    @Override
    public void addPropeller(Propeller propeller) {
        propellerMapper.insert(propeller);
    }

    @Override
    public void updatePropeller(Propeller propeller) {
        propellerMapper.update(propeller);
    }

    @Override
    public void deletePropeller(Long id) {
        propellerMapper.delete(id);
    }

    @Override
    public void batchInsert(List<Propeller> propellers) {
        propellerMapper.batchInsert(propellers);
    }

}
