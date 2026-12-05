# Compilación Android de PoketGame

El repositorio incluye el preset `Android` en `export_presets.cfg` y el script reproducible `tools/build_android.sh`. El proyecto queda preparado para exportar un APK debug, pero Godot no incluye el SDK Android ni las plantillas de exportación dentro del repositorio.

## Requisitos

1. Godot 4.7.2 o posterior, usando la misma versión para instalar las plantillas y exportar.
2. Java JDK 17 o posterior. JDK 21 funciona con la versión de Godot usada durante las pruebas.
3. Android SDK con estos componentes instalados:
   - Android SDK Platform 35 (o la plataforma recomendada por la versión de Godot).
   - Android SDK Build-Tools 35.0.0.
   - Android SDK Platform-Tools (`adb`).
4. Plantillas de exportación Android de Godot. Se instalan desde **Editor > Manage Export Templates** o desde el instalador oficial de Godot.

Configura las variables de entorno antes de compilar. `ANDROID_SDK_ROOT` tiene prioridad sobre `ANDROID_HOME`:

```bash
export JAVA_HOME="/ruta/al/jdk"
export ANDROID_SDK_ROOT="$HOME/Android/Sdk"
export PATH="$PATH:$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin"
```

## Generar APK debug

Desde la raíz del repositorio:

```bash
chmod +x tools/build_android.sh
tools/build_android.sh
```

El resultado esperado es `build/android/PoketGame-debug.apk`.

También se puede elegir otra ruta o ejecutable de Godot:

```bash
GODOT_BIN=/ruta/a/godot OUT_APK="$PWD/PoketGame-debug.apk" tools/build_android.sh
```

Para instalarlo en un dispositivo con depuración USB habilitada:

```bash
adb install -r build/android/PoketGame-debug.apk
```

El script detiene la exportación con un mensaje claro si faltan Godot, Java/SDK, `adb` o las plantillas. No incluye una APK ficticia: el archivo solo aparece después de una exportación real.

## Validación antes de exportar

```bash
godot --headless --path . --editor --quit
godot --headless --path . --quit-after 3
godot --headless --path . -s res://tests/smoke_test.gd
git diff --check
```

La prueba de humo valida la escena principal, autoloads, música y voz, catálogo de 122 registros, diez rivales de género alternado, el código de Pikachu indicado por el usuario, la condición de 20 victorias para Mew/Mewtwo y la franja inferior reservada para controles táctiles.

## Exportación release

Para publicar una versión release configura un keystore propio y firma desde el panel de exportación de Godot. El preset compartido está intencionadamente orientado a un APK debug reproducible; no se sube ninguna contraseña ni clave privada al repositorio.
