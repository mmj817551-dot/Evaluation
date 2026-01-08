package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.EmissionLevel;
import com.wslab.applicabilityevaluation.service.EmissionLevelService;
import com.wslab.applicabilityevaluation.mapper.EmissionLevelMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【emission_level(排放等级表)】的数据库操作Service实现
* @createDate 2025-01-09 15:36:04
*/
@Service
public class EmissionLevelServiceImpl extends ServiceImpl<EmissionLevelMapper, EmissionLevel>
    implements EmissionLevelService{
    @Override
    public boolean saveBatchEmissionLevels(List<EmissionLevel> emissionLevels) {
        return this.saveBatch(emissionLevels);
    }
}




