package com.work.graalvm.image;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan(basePackages = {"com.work.graalvm.core", "com.work.graalvm.image"})
public class NativeLibMain {
    
    public static void main(String[] args) {
        SpringApplication.run(NativeLibMain.class, args);
    }
}