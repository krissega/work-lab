package com.work.graalvm.image.capi;

import com.work.graalvm.core.service.GreetingService;
import com.work.graalvm.image.config.SpringContextHolder;
import org.graalvm.nativeimage.IsolateThread;
import org.graalvm.nativeimage.c.function.CEntryPoint;
import org.graalvm.nativeimage.c.type.CCharPointer;
import org.graalvm.nativeimage.c.type.CTypeConversion;

public class CEntryPoints {
    
    @CEntryPoint(name = "init_context")
    public static int initContext(IsolateThread thread) {
        try {
            System.out.println("[C-ABI] init_context called");
            SpringContextHolder.initialize();
            return 0;
        } catch (Exception e) {
            System.err.println("[C-ABI] Error in init_context: " + e.getMessage());
            e.printStackTrace();
            return -1;
        }
    }
    
    @CEntryPoint(name = "greet")
    public static CCharPointer greet(IsolateThread thread, CCharPointer namePtr) {
        try {
            String name = CTypeConversion.toJavaString(namePtr);
            System.out.println("[C-ABI] greet called with name: " + name);
            
            GreetingService service = SpringContextHolder.getGreetingService();
            String greeting = service.greet(name);
            
            System.out.println("[C-ABI] Returning: " + greeting);
            return CTypeConversion.toCString(greeting).get();
        } catch (Exception e) {
            System.err.println("[C-ABI] Error in greet: " + e.getMessage());
            e.printStackTrace();
            String error = "Error: " + e.getMessage();
            return CTypeConversion.toCString(error).get();
        }
    }
    
    @CEntryPoint(name = "shutdown_context")
    public static int shutdownContext(IsolateThread thread) {
        try {
            System.out.println("[C-ABI] shutdown_context called");
            SpringContextHolder.shutdown();
            return 0;
        } catch (Exception e) {
            System.err.println("[C-ABI] Error in shutdown_context: " + e.getMessage());
            e.printStackTrace();
            return -1;
        }
    }
}