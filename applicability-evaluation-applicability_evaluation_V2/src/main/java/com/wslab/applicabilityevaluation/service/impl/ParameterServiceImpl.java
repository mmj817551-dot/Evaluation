package com.wslab.applicabilityevaluation.service.impl;
import com.wslab.applicabilityevaluation.mapper.ParameterMapper;
import com.wslab.applicabilityevaluation.model.po.Parameters;
import com.wslab.applicabilityevaluation.service.ParameterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
/**
 * ParameterServiceImpl类是ParameterService接口的实现类，负责Parameter数据的业务逻辑处理。
 */
@Service
public class ParameterServiceImpl implements ParameterService {
    private static final Logger logger = LoggerFactory.getLogger(ParameterServiceImpl.class);
    @Autowired
    private ParameterMapper parameterMapper;

    /**
     * 实现ParameterService接口中的addParameter方法，插入新的Parameter记录。
     * 在插入之前，会先判断表是否为空。如果表中有数据，则清空表后再插入。
     * @param parameter 要添加的Parameter对象。
     */
    @Override
    public void addParameter(Parameters parameter) {
        // 先判断表是否为空
        if (!parameterMapper.isEmpty()) {
            // 如果不为空，则先清空表
            parameterMapper.clearParameters();
            parameterMapper.resetAutoIncrement();
            logger.info("Parameters table cleared successfully.");
        }
        else {
            logger.info("Parameters table is empty, ready to insert new data.");
        }
        parameterMapper.insertParameter(parameter);
    }
}
