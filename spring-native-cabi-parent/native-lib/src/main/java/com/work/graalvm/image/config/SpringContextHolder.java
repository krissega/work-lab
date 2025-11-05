package com.work.graalvm.image.config;

import com.work.graalvm.core.service.GreetingService;
import com.work.graalvm.image.NativeLibMain;
import org.springframework.boot.SpringApplication;
import org.springframework.context.ConfigurableApplicationContext;

public class SpringContextHolder {
    
    private static ConfigurableApplicationContext context;
    
    public static synchronized void initialize() {
        if (context != null) {
            return;
        }
        
        try {
            context = SpringApplication.run(NativeLibMain.class, new String[]{});
            System.out.println("[Java] Spring context initialized successfully");
        } catch (Exception e) {
            System.err.println("[Java] Error initializing Spring context: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("Failed to initialize Spring context", e);
        }
    }
    
    public static synchronized GreetingService getGreetingService() {
        if (context == null) {
            throw new IllegalStateException("Spring context not initialized. Call initialize() first.");
        }
        return context.getBean(GreetingService.class);
    }
    
    public static synchronized void shutdown() {
        if (context != null) {
            System.out.println("[Java] Shutting down Spring context");
            context.close();
            context = null;
        }
    }
}