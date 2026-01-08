package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.Harbour;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【harbour(港口表)】的数据库操作Service
* @createDate 2025-01-09 15:39:32
*/
public interface HarbourService extends IService<Harbour> {
    /**
     * 批量添加 Harbours
     *
     * @param harbours 要添加的 Harbour 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchHarbours(List<Harbour> harbours);
}
