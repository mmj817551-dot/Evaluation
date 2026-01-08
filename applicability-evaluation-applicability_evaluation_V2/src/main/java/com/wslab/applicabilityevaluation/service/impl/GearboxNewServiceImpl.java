package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.GearboxNew;
import com.wslab.applicabilityevaluation.service.GearboxNewService;
import com.wslab.applicabilityevaluation.mapper.GearboxNewMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【gearbox_data_table(齿轮箱数据表)】的数据库操作Service实现
* @createDate 2024-12-27 10:49:40
*/
@Service
public class GearboxNewServiceImpl extends ServiceImpl<GearboxNewMapper, GearboxNew>
    implements GearboxNewService{
    @Override
    public boolean saveBatchGearboxNews(List<GearboxNew> gearboxNews) {
        return this.saveBatch(gearboxNews);
    }
}




