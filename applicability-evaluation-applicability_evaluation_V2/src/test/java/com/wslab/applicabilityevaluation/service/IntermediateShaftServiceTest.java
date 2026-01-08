package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.GrankShaft;
import com.wslab.applicabilityevaluation.model.po.IntermediateShaft;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
class IntermediateShaftServiceTest {
    @Autowired
    private IntermediateShaftService intermediateShaftService;
    @Test
    public void testQueryById() {
        // 假设数据库中已有一条记录，ID 为 1
        IntermediateShaft byId = intermediateShaftService.getById(1);

        // 断言查询结果不为空
        Assertions.assertNotNull(byId);
        System.out.println("根据 ID 查询到的数据：" + byId);
    }
}