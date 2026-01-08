package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.PropellerNew;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【propeller_data_table(螺旋桨数据表
)】的数据库操作Service
* @createDate 2024-12-27 10:49:40
*/
public interface PropellerNewService extends IService<PropellerNew> {
    /**
     * 批量添加 PropellerNews
     *
     * @param propellerNews 要添加的 PropellerNew 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchPropellerNews(List<PropellerNew> propellerNews);
}
