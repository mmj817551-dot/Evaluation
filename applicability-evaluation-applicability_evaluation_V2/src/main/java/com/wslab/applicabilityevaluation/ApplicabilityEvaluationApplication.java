package com.wslab.applicabilityevaluation;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 适用性评估系统的入口类。
 * 使用@SpringBootApplication注解标记为Spring Boot应用程序。
 */
@SpringBootApplication
@MapperScan("com.wslab.applicabilityevaluation.mapper")
public class ApplicabilityEvaluationApplication {

    public static void main(String[] args) {
        SpringApplication.run(ApplicabilityEvaluationApplication.class, args);
    }
}

