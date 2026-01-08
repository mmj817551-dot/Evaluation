package com.wslab.applicabilityevaluation.mapper;
import com.wslab.applicabilityevaluation.model.po.Parameters;
import org.apache.ibatis.annotations.*;
import java.util.List;
/**
 * ParameterMapper接口，用于操作Parameter实体类的数据。
 */
@Mapper
public interface ParameterMapper{
    /**
     * 插入新的参数记录。
     * @param parameter Parameter对象。
     */
    void insertParameter(Parameters parameter);

    /**
     * 根据ID获取参数记录。
     * @param id 参数ID。
     * @return 对应的Parameter对象。
     */
    Parameters findById(Long id);

    /**
     * 获取所有参数记录。
     * @return Parameter对象列表。
     */
    List<Parameters> findAll();

    /**
     * 更新参数记录。
     * @param parameter Parameter对象。
     */
    void updateParameter(Parameters parameter);

    /**
     * 根据ID删除参数记录。
     * @param id 参数ID。
     */
    void deleteById(Long id);

    /**
     * 清空Parameter表中的所有记录。
     */
    void clearParameters();

    /**
     * 重置表的自增索引。
     */
    void resetAutoIncrement();

    /**
     * 判断Parameter表是否为空。
     * @return 是否为空的布尔值。
     */
    boolean isEmpty();
}