@echo off
echo Building Spring Native C-ABI Demo...

where native-image >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Error: native-image no encontrado
    exit /b 1
)

call mvn -pl native-lib -am -DskipTests clean package

echo Build completado! Ejecuta: python demo.py