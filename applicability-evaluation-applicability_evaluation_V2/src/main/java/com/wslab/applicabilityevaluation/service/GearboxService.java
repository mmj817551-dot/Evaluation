package com.wslab.applicabilityevaluation.service;
import com.wslab.applicabilityevaluation.model.po.Gearbox;
import java.util.List;

/**
 * 齿轮箱相关操作的服务接口。
 * 该接口定义了对齿轮箱（gearbox）进行业务逻辑处理的方法。
 */
public interface GearboxService {

    /**
     * 获取所有齿轮箱。
     *
     * @return 返回一个包含所有齿轮箱对象的列表。
     * 该方法用于查询数据库中所有的齿轮箱记录。
     */
    List<Gearbox> getAllGearboxes();

    /**
     * 根据ID获取齿轮箱。
     *
     * @param id 齿轮箱的唯一标识符（ID）。
     * @return 返回对应ID的齿轮箱对象。
     * 如果指定ID的记录存在，则返回该齿轮箱对象，否则返回null。
     */
    Gearbox getGearboxById(Long id);

    /**
     * 添加新的齿轮箱。
     *
     * @param gearbox 齿轮箱对象，包含要添加的齿轮箱的所有属性。
     * 该方法用于将新的齿轮箱记录插入到数据库中。
     */
    void addGearbox(Gearbox gearbox);

    /**
     * 更新齿轮箱。
     *
     * @param gearbox 齿轮箱对象，包含要更新的齿轮箱的所有属性。
     * 此对象应包含要更新记录的ID，以便找到对应的记录进行更新。
     * 该方法用于修改数据库中已有的齿轮箱记录。
     */
    void updateGearbox(Gearbox gearbox);

    /**
     * 删除齿轮箱。
     *
     * @param id 齿轮箱的唯一标识符（ID）。
     * 该方法用于根据指定ID删除数据库中对应的齿轮箱记录。
     */
    void deleteGearbox(Long id);

    /**
     * 批量插入齿轮箱。
     *
     * @param gearboxes 包含多个齿轮箱对象的列表。
     * 该方法用于将多个新的齿轮箱记录批量插入到数据库中，以提高插入效率。
     */
    void batchInsert(List<Gearbox> gearboxes);
}
