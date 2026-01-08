package com.wslab.applicabilityevaluation.service;

import com.wslab.applicabilityevaluation.model.po.GearboxNew;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import static org.junit.jupiter.api.Assertions.*;
@SpringBootTest
class GearboxNewServiceTest {
    @Autowired
    private GearboxNewService gearboxNewService;
    @Test
    public void testQueryById() {
        // 假设数据库中已有一条记录，ID 为 1
        GearboxNew gearboxNew = gearboxNewService.getById(1);

        // 断言查询结果不为空
        Assertions.assertNotNull(gearboxNew);
        System.out.println("根据 ID 查询到的数据：" + gearboxNew);
    }
}