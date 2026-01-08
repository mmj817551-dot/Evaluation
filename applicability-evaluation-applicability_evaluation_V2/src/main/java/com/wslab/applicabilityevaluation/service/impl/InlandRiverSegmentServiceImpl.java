package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.mapper.InlandRiverSegmentMapper;
import com.wslab.applicabilityevaluation.model.po.InlandRiverSegment;
import com.wslab.applicabilityevaluation.service.InlandRiverSegmentService;
import org.springframework.stereotype.Service;
import java.util.List;
/**
* @author zaq1115
* @description 针对表【inland_river_segment】的数据库操作Service实现
* @createDate 2025-01-08 17:34:11
*/
@Service
public class InlandRiverSegmentServiceImpl extends ServiceImpl<InlandRiverSegmentMapper, InlandRiverSegment>
    implements InlandRiverSegmentService {

    @Override
    public boolean saveBatchSegments(List<InlandRiverSegment> segments) {
        return this.saveBatch(segments);
    }
}




