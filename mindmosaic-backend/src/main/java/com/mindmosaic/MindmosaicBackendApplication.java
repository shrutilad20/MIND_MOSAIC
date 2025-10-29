package com.mindmosaic;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication(scanBasePackages = "com.mindmosaic")
public class MindmosaicBackendApplication {
    public static void main(String[] args) {
        SpringApplication.run(MindmosaicBackendApplication.class, args);
    }
}
