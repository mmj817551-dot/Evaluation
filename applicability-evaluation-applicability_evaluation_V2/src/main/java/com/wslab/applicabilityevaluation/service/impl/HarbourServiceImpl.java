package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.Harbour;
import com.wslab.applicabilityevaluation.service.HarbourService;
import com.wslab.applicabilityevaluation.mapper.HarbourMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【harbour(港口表)】的数据库操作Service实现
* @createDate 2025-01-09 15:39:32
*/
@Service
public class HarbourServiceImpl extends ServiceImpl<HarbourMapper, Harbour>
    implements HarbourService{
    @Override
    public boolean saveBatchHarbours(List<Harbour> harbours) {
        return this.saveBatch(harbours);
    }
}




