package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.SternShaft;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【stern_shaft_data_table(尾轴数据表)】的数据库操作Service
* @createDate 2024-12-27 10:49:40
*/
public interface SternShaftService extends IService<SternShaft> {
    /**
     * 批量添加 SternShafts
     *
     * @param sternShafts 要添加的 SternShaft 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchSternShafts(List<SternShaft> sternShafts);
}
