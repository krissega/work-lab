# Spring Boot 3 + GraalVM Native + C-ABI + Python

Proyecto Maven multi-módulo que demuestra inyección de dependencias de Spring dentro de una librería nativa compilada con GraalVM, expuesta mediante C-ABI para Python.

## 🏗️ Estructura

```
spring-native-cabi-parent/
├── app-core/
│   └── src/main/java/com/work/graalvm/core/
│       ├── CoreConfig.java
│       └── service/GreetingService.java
└── native-lib/
    └── src/main/java/com/work/graalvm/image/
        ├── NativeLibMain.java
        ├── capi/CEntryPoints.java
        └── config/SpringContextHolder.java
```

## 🚀 Compilar y Ejecutar

```bash
# Compilar
mvn -pl native-lib -am -DskipTests clean package

# Ejecutar
python3 demo.py
```

## 📦 Paquetes

- **com.work.graalvm.core** - Lógica de negocio con Spring DI
- **com.work.graalvm.image** - Librería nativa con C-ABI

## 🔧 Requisitos

- GraalVM 21+ con Native Image
- Maven 3.8+
- Python 3.7+