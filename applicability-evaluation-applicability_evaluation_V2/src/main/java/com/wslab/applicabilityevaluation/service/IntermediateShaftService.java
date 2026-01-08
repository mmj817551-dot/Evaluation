package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.IntermediateShaft;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【intermediate_shaft_data_table(中间轴数据表)】的数据库操作Service
* @createDate 2024-12-27 10:49:40
*/
public interface IntermediateShaftService extends IService<IntermediateShaft> {
    /**
     * 批量添加 IntermediateShafts
     *
     * @param intermediateShafts 要添加的 IntermediateShaft 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchIntermediateShafts(List<IntermediateShaft> intermediateShafts);
}
