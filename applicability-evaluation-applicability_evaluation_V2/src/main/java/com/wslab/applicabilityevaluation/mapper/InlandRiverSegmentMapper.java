package com.wslab.applicabilityevaluation.mapper;

import com.wslab.applicabilityevaluation.model.po.InlandRiverSegment;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

/**
* @author zaq1115
* @description 针对表【inland_river_segment】的数据库操作Mapper
* @createDate 2025-01-08 17:34:11
* @Entity com.wslab.applicabilityevaluation.model.po.InlandRiverSegment
*/
public interface InlandRiverSegmentMapper extends BaseMapper<InlandRiverSegment> {
    /**
     * 根据 segment 查询 applicableShipTonnage 字段值
     *
     * @param segment 航段名称
     * @return 返回 applicableShipTonnage 字段值
     */
    @Select("SELECT applicableShipTonnage FROM inland_river_segment WHERE segmentName = #{segment}")
    String selectApplicableShipTonnageBySegment(@Param("segment") String segment);


    @Select("SELECT coastalEmissionLevel FROM inland_river_segment WHERE segmentName = #{segment}")
    String selectCoastalEmissionLevelBySegment(@Param("segment") String segment);

    @Select("SELECT segmentLength FROM inland_river_segment WHERE segmentName = #{segment}")
    Integer selectSegmentLengthBySegment(@Param("segment") String segment);
}




