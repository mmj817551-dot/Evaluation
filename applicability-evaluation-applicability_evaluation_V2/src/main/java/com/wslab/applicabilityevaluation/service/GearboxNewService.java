package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.GearboxNew;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【gearbox_data_table(齿轮箱数据表)】的数据库操作Service
* @createDate 2024-12-27 10:49:40
*/
public interface GearboxNewService extends IService<GearboxNew> {
    /**
     * 批量添加 GearboxNews
     *
     * @param gearboxNews 要添加的 GearboxNew 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchGearboxNews(List<GearboxNew> gearboxNews);
}
