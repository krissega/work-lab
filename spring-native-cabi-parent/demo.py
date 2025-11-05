#!/usr/bin/env python3
"""Demo script para probar la librería nativa Spring con C-ABI"""

import ctypes
import sys
import os
import platform

def find_library():
    system = platform.system()
    base_path = "native-lib/target"
    
    if system == "Linux":
        lib_name = "libspringnativelib.so"
    elif system == "Darwin":
        lib_name = "libspringnativelib.dylib"
    elif system == "Windows":
        lib_name = "springnativelib.dll"
    else:
        raise RuntimeError(f"Sistema operativo no soportado: {system}")
    
    lib_path = os.path.join(base_path, lib_name)
    
    if not os.path.exists(lib_path):
        raise FileNotFoundError(
            f"No se encontró la librería en: {lib_path}\n"
            f"Asegúrate de compilar primero con: mvn -pl native-lib -am -DskipTests clean package"
        )
    
    return lib_path

def main():
    print("=" * 60)
    print("Demo: Spring Boot 3 + GraalVM Native + C-ABI + Python")
    print("=" * 60)
    print()
    
    try:
        lib_path = find_library()
        print(f"📚 Cargando librería: {lib_path}")
        lib = ctypes.CDLL(lib_path)
        print("✅ Librería cargada exitosamente")
        print()
    except Exception as e:
        print(f"❌ Error al cargar la librería: {e}")
        sys.exit(1)
    
    lib.init_context.argtypes = [ctypes.c_void_p]
    lib.init_context.restype = ctypes.c_int
    lib.greet.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
    lib.greet.restype = ctypes.c_char_p
    lib.shutdown_context.argtypes = [ctypes.c_void_p]
    lib.shutdown_context.restype = ctypes.c_int
    
    thread = None
    
    try:
        print("🚀 Inicializando contexto de Spring...")
        result = lib.init_context(thread)
        
        if result != 0:
            print(f"❌ Error al inicializar el contexto (código: {result})")
            sys.exit(1)
        
        print("✅ Contexto de Spring inicializado correctamente")
        print()
        
        names = ["Kristel", "Mundo", "GraalVM", "Python"]
        
        for name in names:
            print(f"👋 Llamando greet('{name}')...")
            greeting = lib.greet(thread, name.encode('utf-8'))
            
            if greeting:
                greeting_str = greeting.decode('utf-8')
                print(f"   📝 Respuesta: {greeting_str}")
            else:
                print(f"   ❌ No se recibió respuesta")
            print()
        
        print("🔒 Cerrando contexto de Spring...")
        result = lib.shutdown_context(thread)
        
        if result != 0:
            print(f"❌ Error al cerrar el contexto (código: {result})")
            sys.exit(1)
        
        print("✅ Contexto cerrado correctamente")
        print()
        
    except Exception as e:
        print(f"❌ Error durante la ejecución: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
    
    print("=" * 60)
    print("✨ Demo completado exitosamente")
    print("=" * 60)

if __name__ == "__main__":
    main()