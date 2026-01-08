package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.Propeller;

import java.util.List;

public interface PropellerService {

    // 获取所有螺旋桨
    List<Propeller> getAllPropellers();

    // 根据ID获取螺旋桨
    Propeller getPropellerById(Long id);

    // 添加新的螺旋桨
    void addPropeller(Propeller propeller);

    // 更新螺旋桨
    void updatePropeller(Propeller propeller);

    // 删除螺旋桨
    void deletePropeller(Long id);

    // 批量插入螺旋桨
    void batchInsert(List<Propeller> propellers);

}
