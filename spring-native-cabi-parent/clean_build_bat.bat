@echo off
setlocal

echo ========================================
echo Limpieza y Compilacion Completa
echo Spring Native C-ABI Project (Windows)
echo ========================================
echo.

echo IMPORTANTE: Para compilar en Windows necesitas:
echo   1. Visual Studio Build Tools instalado
echo   2. Windows SDK instalado
echo   3. Ejecutar desde "x64 Native Tools Command Prompt for VS"
echo.
echo ¿Estas ejecutando desde x64 Native Tools Command Prompt? (S/N)
set /p CONFIRM=
if /i not "%CONFIRM%"=="S" (
    echo.
    echo Por favor, abre "x64 Native Tools Command Prompt for VS" y ejecuta este script ahi.
    echo Busca en el menu Inicio: "x64 Native Tools Command Prompt for VS 2022"
    echo.
    pause
    exit /b 1
)
echo.

echo [1/6] Verificando estructura de paquetes...
if not exist "native-lib\src\main\java\com\work\graalvm\image\NativeLibMain.java" (
    echo ERROR: No se encuentra NativeLibMain.java
    pause
    exit /b 1
)
if not exist "native-lib\src\main\java\com\work\graalvm\image\capi\CEntryPoints.java" (
    echo ERROR: No se encuentra CEntryPoints.java con @CEntryPoint
    pause
    exit /b 1
)
echo   - Estructura correcta verificada
echo.

echo [2/6] Limpiando con Maven...
call mvn clean
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven clean fallo
    pause
    exit /b 1
)
echo.

echo [3/6] Eliminando carpetas target...
if exist "app-core\target" rmdir /s /q "app-core\target"
if exist "native-lib\target" rmdir /s /q "native-lib\target"
if exist "target" rmdir /s /q "target"
echo   - Carpetas target eliminadas
echo.

echo [4/6] Limpiando cache Maven...
set CACHE_PATH=%USERPROFILE%\.m2\repository\com\work\graalvm
if exist "%CACHE_PATH%" (
    echo   - Eliminando cache: %CACHE_PATH%
    rmdir /s /q "%CACHE_PATH%"
) else (
    echo   - No hay cache para limpiar
)
echo.

echo [5/6] Verificando GraalVM y Toolchain...
where native-image >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: native-image no encontrado en PATH
    echo Verifica que GraalVM este instalado correctamente
    pause
    exit /b 1
)

where cl.exe >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo.@echo off
setlocal

echo ========================================
echo Limpieza y Compilacion Completa
echo Spring Native C-ABI Project
echo ========================================
echo.

echo [1/6] Verificando estructura de paquetes...
if not exist "native-lib\src\main\java\com\work\graalvm\image\NativeLibMain.java" (
    echo ERROR: No se encuentra NativeLibMain.java en la ubicacion correcta
    echo Debe estar en: native-lib\src\main\java\com\work\graalvm\image\
    pause
    exit /b 1
)
echo   - NativeLibMain.java encontrado
echo.

echo [2/6] Limpiando con Maven...
call mvn clean
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven clean fallo
    pause
    exit /b 1
)
echo.

echo [3/6] Eliminando carpetas target manualmente...
if exist "app-core\target" (
    echo   - Eliminando app-core\target
    rmdir /s /q "app-core\target"
)
if exist "native-lib\target" (
    echo   - Eliminando native-lib\target
    rmdir /s /q "native-lib\target"
)
if exist "target" (
    echo   - Eliminando target raiz
    rmdir /s /q "target"
)
echo.

echo [4/6] Limpiando cache de Maven local...
set CACHE_PATH=%USERPROFILE%\.m2\repository\com\work\graalvm
if exist "%CACHE_PATH%" (
    echo   - Eliminando cache: %CACHE_PATH%
    rmdir /s /q "%CACHE_PATH%"
) else (
    echo   - No hay cache para limpiar
)
echo.

echo [5/6] Verificando GraalVM...
where native-image >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: native-image no encontrado en PATH
    echo.
    echo Verifica que GraalVM este instalado y configurado:
    echo   - JAVA_HOME debe apuntar a GraalVM
    echo   - native-image debe estar en PATH
    echo   - Ejecuta: gu install native-image
    echo.
    pause
    exit /b 1
)

echo   - GraalVM detectado:
java -version
echo.

echo [6/6] Compilando proyecto completo...
echo.
echo IMPORTANTE: Esto puede tomar 5-10 minutos en la primera compilacion
echo.
call mvn -pl native-lib -am -DskipTests -X package

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo ERROR: Compilacion fallida
    echo ========================================
    echo.
    echo Revisa los mensajes de error arriba.
    echo Si menciona "com.example.nativelib", hay un problema de cache.
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo COMPILACION EXITOSA
echo ========================================
echo.
echo Archivos generados:
dir /b "native-lib\target\*.dll" 2>nul
dir /b "native-lib\target\*.h" 2>nul
echo.

if exist "native-lib\target\springnativelib.dll" (
    echo [OK] Libreria nativa encontrada:
    dir "native-lib\target\springnativelib.dll"
) else (
    echo [?] No se encontro springnativelib.dll
    echo Archivos en target:
    dir "native-lib\target"
)

echo.
echo Para ejecutar el demo:
echo   python demo.py
echo.
pause