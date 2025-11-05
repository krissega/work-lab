package com.work.graalvm.core.service;

import org.springframework.stereotype.Service;

@Service
public class GreetingService {
    
    public String greet(String name) {
        if (name == null || name.trim().isEmpty()) {
            return "Hola, desconocido";
        }
        return "Hola, " + name;
    }
}