package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.IntermediateShaft;
import com.wslab.applicabilityevaluation.service.IntermediateShaftService;
import com.wslab.applicabilityevaluation.mapper.IntermediateShaftMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【intermediate_shaft_data_table(中间轴数据表)】的数据库操作Service实现
* @createDate 2024-12-27 10:49:40
*/
@Service
public class IntermediateShaftServiceImpl extends ServiceImpl<IntermediateShaftMapper, IntermediateShaft>
    implements IntermediateShaftService{
    @Override
    public boolean saveBatchIntermediateShafts(List<IntermediateShaft> intermediateShafts) {
        return this.saveBatch(intermediateShafts);
    }
}




