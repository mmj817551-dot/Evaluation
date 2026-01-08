package com.wslab.applicabilityevaluation.service;
import com.wslab.applicabilityevaluation.model.po.Parameters;
/**
 * ParameterService接口定义了处理Parameter对象的服务方法。
 */
public interface ParameterService {
    /**
     * 添加新的Parameter记录。
     * @param parameter 要添加的Parameter对象。
     */
    void addParameter(Parameters parameter);
}