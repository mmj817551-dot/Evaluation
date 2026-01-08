package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.PropellerNew;
import com.wslab.applicabilityevaluation.service.PropellerNewService;
import com.wslab.applicabilityevaluation.mapper.PropellerNewMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【propeller_data_table(螺旋桨数据表
)】的数据库操作Service实现
* @createDate 2024-12-27 10:49:40
*/
@Service
public class PropellerNewServiceImpl extends ServiceImpl<PropellerNewMapper, PropellerNew>
    implements PropellerNewService{
    @Override
    public boolean saveBatchPropellerNews(List<PropellerNew> propellerNews) {
        return this.saveBatch(propellerNews);
    }
}




