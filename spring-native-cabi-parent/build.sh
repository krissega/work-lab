#!/bin/bash
set -e

echo "Building Spring Native C-ABI Demo..."

if ! command -v native-image &> /dev/null; then
    echo "Error: native-image no encontrado"
    exit 1
fi

mvn -pl native-lib -am -DskipTests clean package

echo "Build completado! Ejecuta: python3 demo.py"