package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.SternShaft;
import com.wslab.applicabilityevaluation.service.SternShaftService;
import com.wslab.applicabilityevaluation.mapper.SternShaftMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【stern_shaft_data_table(尾轴数据表)】的数据库操作Service实现
* @createDate 2024-12-27 10:49:40
*/
@Service
public class SternShaftServiceImpl extends ServiceImpl<SternShaftMapper, SternShaft>
    implements SternShaftService{
    @Override
    public boolean saveBatchSternShafts(List<SternShaft> sternShafts) {
        return this.saveBatch(sternShafts);
    }
}




