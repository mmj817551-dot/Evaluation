package com.wslab.applicabilityevaluation.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wslab.applicabilityevaluation.model.po.EvaluationResult;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;
/**
 * @author zaq1115
 * @description 针对表【evaluation_result(指标计算结果表)】的数据库操作Mapper
 * @createDate 2024-12-10 12:36:41
 */
@Mapper
public interface EvaluationResultMapper{
    /**
     * 保存评估结果到数据库。
     * @param result 评估结果对象。
     */
    void save(EvaluationResult result);

    /**
     * 获取所有评估结果的记录。
     * @return 评估结果列表。
     */
    List<EvaluationResult> findAll();

    /**
     * 批量保存评估结果。
     * @param results 评估结果对象列表。
     */
    void saveBatch(List<EvaluationResult> results);

    /**
     * 判断评估结果表是否为空。
     * @return 是否为空的布尔值。
     */
    boolean isEmpty();

    /**
     * 清空所有评估结果的记录。
     */
    void deleteAll();
}