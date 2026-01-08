package com.wslab.applicabilityevaluation.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.wslab.applicabilityevaluation.model.po.Paretofront;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;
/**
 * 遍历法帕累托前沿结果数据库表的Mapper接口。
 */
@Mapper
public interface ParetoFrontMapper{
    /**
     * 将遍历法的帕累托前沿结果保存到数据库。
     * @param paretoFront 遍历法计算后的帕累托前沿结果对象。
     */
    void save(Paretofront paretoFront);

    /**
     * 获取遍历法计算后的所有帕累托前沿结果的记录。
     * @return 帕累托前沿结果列表。
     */
    List<Paretofront> findAll();

    /**
     * 批量保存遍历法帕累托前沿结果。
     * @param paretoFronts 帕累托前沿结果列表。
     */
    void saveBatch(List<Paretofront> paretoFronts);

    /**
     * 清空所有遍历法帕累托前沿结果的记录。
     */
    void deleteAll();
    /**
     * 判断遍历法结果表是否为空。
     * @return 是否为空的布尔值。
     */
    boolean isEmpty();
}