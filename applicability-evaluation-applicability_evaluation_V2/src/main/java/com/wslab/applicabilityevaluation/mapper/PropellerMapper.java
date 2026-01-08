package com.wslab.applicabilityevaluation.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wslab.applicabilityevaluation.model.po.Propeller;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;

/**
 * 螺旋桨数据库表的Mapper接口。
 */
@Mapper
public interface PropellerMapper{

    /**
     * 获取所有螺旋桨的记录。
     * @return 螺旋桨列表。
     */
    List<Propeller> findAll();

    /**
     * 根据ID获取螺旋桨的记录。
     * @param id 螺旋桨ID。
     * @return 螺旋桨对象。
     */
    Propeller findById(Long id);

    /**
     * 获取所有螺旋桨的ID。
     * @return 螺旋桨ID列表。
     */
    List<Integer> getAllIds();

    /**
     * 插入新的螺旋桨记录。
     * @param propeller 螺旋桨对象。
     */
    void insert(Propeller propeller);

    /**
     * 更新螺旋桨记录。
     * @param propeller 螺旋桨对象。
     */
    void update(Propeller propeller);

    /**
     * 删除螺旋桨记录。
     * @param id 螺旋桨ID。
     */
    void delete(Long id);

    /**
     * 批量插入螺旋桨记录。
     * @param propellers 螺旋桨列表。
     */
    void batchInsert(List<Propeller> propellers);
}
