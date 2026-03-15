package com.homework.foreach;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

// 必须添加这个注解，否则Spring Boot无法自动配置
@SpringBootApplication
public class ForeachApplication {
    public static void main(String[] args) {
        SpringApplication.run(ForeachApplication.class, args);
    }
}