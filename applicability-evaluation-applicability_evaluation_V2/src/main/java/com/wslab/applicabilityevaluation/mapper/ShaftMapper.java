package com.wslab.applicabilityevaluation.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wslab.applicabilityevaluation.model.po.Shaft;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;
/**
 * 用于与轴数据库表交互的Mapper接口。
 */
@Mapper
public interface ShaftMapper{
    /**
     * 获取所有轴的记录。
     * @return 轴对象列表。
     */
    List<Shaft> findAll();

    /**
     * 根据ID获取特定的轴记录。
     * @param id 轴ID。
     * @return 轴对象。
     */
    Shaft findById(Long id);

    /**
     * 获取所有轴的ID。
     * @return 轴ID列表。
     */
    List<Integer> getAllIds();

    /**
     * 插入新的轴系记录。
     * @param shaft 轴系对象。
     */
    void insert(Shaft shaft);

    /**
     * 更新轴系记录。
     * @param shaft 轴系对象。
     */
    void update(Shaft shaft);

    /**
     * 删除轴系记录。
     * @param id 轴系ID。
     */
    void delete(Long id);

    /**
     * 批量插入轴系记录。
     * @param shafts 轴系列表。
     */
    void batchInsert(List<Shaft> shafts);
}
