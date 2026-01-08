package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.EmissionLevel;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【emission_level(排放等级表)】的数据库操作Service
* @createDate 2025-01-09 15:36:04
*/
public interface EmissionLevelService extends IService<EmissionLevel> {
    /**
     * 批量添加 Emission Levels
     *
     * @param emissionLevels 要添加的 EmissionLevel 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchEmissionLevels(List<EmissionLevel> emissionLevels);
}
