package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.WaterArea;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
* @author zaq1115
* @description 针对表【water_area(水域表)】的数据库操作Service
* @createDate 2025-01-09 15:39:32
*/
public interface WaterAreaService extends IService<WaterArea> {
    /**
     * 批量添加 Water Areas
     *
     * @param waterAreas 要添加的 WaterArea 对象列表
     * @return 是否全部保存成功
     */
    boolean saveBatchWaterAreas(List<WaterArea> waterAreas);
}
