package com.wslab.applicabilityevaluation.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wslab.applicabilityevaluation.model.po.Gearbox;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;
/**
 * 齿轮箱数据库表的Mapper接口。
 */
@Mapper
public interface GearboxMapper{

    /**
     * 获取所有齿轮箱的记录。
     * @return 齿轮箱列表。
     */
    List<Gearbox> findAll();

    /**
     * 根据ID获取齿轮箱的记录。
     * @param id 齿轮箱ID。
     * @return 对应的齿轮箱对象。
     */
    Gearbox findById(Long id);

    /**
     * 获取所有齿轮箱的ID。
     * @return 齿轮箱ID列表。
     */
    List<Integer> getAllIds();

    /**
     * 插入新的齿轮箱记录。
     *
     * @param gearbox 齿轮箱对象，包含要插入的齿轮箱的所有属性。
     *                该方法用于将新的齿轮箱记录插入到数据库中。
     * @return
     */
    void insert(Gearbox gearbox);

    /**
     * 更新齿轮箱记录。
     *
     * @param gearbox 齿轮箱对象，包含要更新的齿轮箱的所有属性。
     * 此对象应包含要更新记录的ID，以便找到对应的记录进行更新。
     * 该方法用于修改数据库中已有的齿轮箱记录。
     */
    void update(Gearbox gearbox);

    /**
     * 删除齿轮箱记录。
     *
     * @param id 齿轮箱的唯一标识符（ID）。
     * 该方法用于根据指定ID删除数据库中对应的齿轮箱记录。
     */
    void delete(Long id);

    /**
     * 批量插入齿轮箱记录。
     *
     * @param gearboxes 包含多个齿轮箱对象的列表。
     * 该方法用于将多个新的齿轮箱记录批量插入到数据库中，以提高插入效率。
     */
    void batchInsert(List<Gearbox> gearboxes);
}