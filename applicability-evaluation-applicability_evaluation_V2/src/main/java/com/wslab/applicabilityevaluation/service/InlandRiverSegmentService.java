package com.wslab.applicabilityevaluation.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.wslab.applicabilityevaluation.model.po.InlandRiverSegment;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【inland_river_segment】的数据库操作Service
* @createDate 2025-01-08 17:34:11
*/
public interface InlandRiverSegmentService extends IService<InlandRiverSegment> {
    /**
     * 批量添加 Inland River Segments
     *
     * @param segments 要添加的 InlandRiverSegment 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchSegments(List<InlandRiverSegment> segments);
}
