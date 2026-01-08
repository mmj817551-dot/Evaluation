package com.wslab.applicabilityevaluation.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.wslab.applicabilityevaluation.model.po.WaterArea;
import com.wslab.applicabilityevaluation.service.WaterAreaService;
import com.wslab.applicabilityevaluation.mapper.WaterAreaMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【water_area(水域表)】的数据库操作Service实现
* @createDate 2025-01-09 15:39:32
*/
@Service
public class WaterAreaServiceImpl extends ServiceImpl<WaterAreaMapper, WaterArea>
    implements WaterAreaService{
    @Override
    public boolean saveBatchWaterAreas(List<WaterArea> waterAreas) {
        return this.saveBatch(waterAreas);
    }
}




