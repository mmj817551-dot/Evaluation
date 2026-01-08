package com.wslab.applicabilityevaluation.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wslab.applicabilityevaluation.model.po.Powerunit;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;
/**
 * 动力单元数据库表的Mapper接口。
 */
@Mapper
public interface PowerUnitMapper{
    /**
     * 获取所有动力单元的记录。
     * @return 动力单元列表。
     */
    List<Powerunit> findAll();

    /**
     * 根据ID获取动力单元的记录。
     * @param id 动力单元ID。
     * @return 动力单元对象。
     */
    Powerunit findById(Long id);

    /**
     * 获取所有动力单元的ID。
     * @return 动力单元ID列表。
     */
    List<Integer> getAllIds();

    // 插入新动力单元
    void insert(Powerunit powerUnit);

    // 批量插入
    void batchInsert(List<Powerunit> powerUnits);

    // 更新动力单元
    void update(Powerunit powerUnit);

    // 删除动力单元
    void delete(Long id);
}