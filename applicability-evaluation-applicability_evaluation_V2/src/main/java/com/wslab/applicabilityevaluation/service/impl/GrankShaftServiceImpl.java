package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.GrankShaft;
import com.wslab.applicabilityevaluation.service.GrankShaftService;
import com.wslab.applicabilityevaluation.mapper.GrankShaftMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【grank_shaft_data_table(曲轴数据表)】的数据库操作Service实现
* @createDate 2024-12-27 10:49:40
*/
@Service
public class GrankShaftServiceImpl extends ServiceImpl<GrankShaftMapper, GrankShaft>
    implements GrankShaftService{
    @Override
    public boolean saveBatchGrankShafts(List<GrankShaft> grankShafts) {
        return this.saveBatch(grankShafts);
    }
}




