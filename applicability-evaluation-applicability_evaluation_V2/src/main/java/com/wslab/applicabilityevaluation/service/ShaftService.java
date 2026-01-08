package com.wslab.applicabilityevaluation.service;
import com.wslab.applicabilityevaluation.model.po.Shaft;
import java.util.List;

/**
 * 轴系相关操作的服务接口。
 */
public interface ShaftService {
    /**
     * 获取所有轴系。
     * @return 轴系列表。
     */
    List<Shaft> getAllShafts();

    /**
     * 根据ID获取轴系。
     * @param id 轴系ID。
     * @return 轴系对象。
     */
    Shaft getShaftById(Long id);

    /**
     * 添加新的轴系。
     * @param shaft 轴系对象。
     */
    void addShaft(Shaft shaft);

    /**
     * 更新轴系。
     * @param shaft 轴系对象。
     */
    void updateShaft(Shaft shaft);

    /**
     * 删除轴系。
     * @param id 轴系ID。
     */
    void deleteShaft(Long id);

    /**
     * 批量插入轴系。
     * @param shafts 轴系列表。
     */
    void batchInsert(List<Shaft> shafts);

}
