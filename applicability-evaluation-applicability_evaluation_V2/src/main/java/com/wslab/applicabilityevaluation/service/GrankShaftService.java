package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.GrankShaft;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【grank_shaft_data_table(曲轴数据表)】的数据库操作Service
* @createDate 2024-12-27 10:49:40
*/
public interface GrankShaftService extends IService<GrankShaft> {
    /**
     * 批量添加 GrankShafts
     *
     * @param grankShafts 要添加的 GrankShaft 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchGrankShafts(List<GrankShaft> grankShafts);
}
