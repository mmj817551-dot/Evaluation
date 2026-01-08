package com.wslab.applicabilityevaluation.mapper;
import com.wslab.applicabilityevaluation.model.dto.Individual;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;

@Mapper
public interface IndividualResultMapper{

    /**
     * 保存 NSGA-II 的优化结果到数据库。
     * @param individual NSGA-II 优化结果对象。
     */
    void save(Individual individual);

    /**
     * 获取所有 NSGA-II 的优化结果。
     * @return NSGA-II 优化结果列表。
     */
    List<Individual> findAll();

    /**
     * 批量保存 NSGA-II 的优化结果。
     * @param results NSGA-II 结果对象列表。
     */
    void saveBatch(List<Individual> results);

    /**
     * 清空所有 NSGA-II 结果的记录。
     */
    void deleteAll();
    /**
     * 判断NSGA-II结果表是否为空。
     * @return 是否为空的布尔值。
     */
    boolean isEmpty();
}
