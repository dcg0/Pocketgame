#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-godot}"
OUT_DIR="${OUT_DIR:-$ROOT/build/android}"
OUT_APK="${OUT_APK:-$OUT_DIR/ProfesorDC-debug.apk}"

fail() {
  echo "ERROR: $1" >&2
  exit 1
}

command -v "$GODOT_BIN" >/dev/null 2>&1 || fail "No se encontró Godot. Instala Godot 4.x y define GODOT_BIN si está en otra ruta."

if [[ -z "${ANDROID_HOME:-}" && -z "${ANDROID_SDK_ROOT:-}" ]]; then
  fail "Falta ANDROID_HOME o ANDROID_SDK_ROOT. Instala Android SDK Platform 35, Build-Tools 35.0.0 y Platform-Tools."
fi

SDK_DIR="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
[[ -d "$SDK_DIR" ]] || fail "El SDK Android no existe en $SDK_DIR."

TEMPLATES_DIR="${GODOT_TEMPLATE_DIR:-$HOME/.local/share/godot/export_templates}"
if ! find "$TEMPLATES_DIR" -type f \( -iname '*android*' -o -iname 'android_source.zip' \) -print -quit 2>/dev/null | grep -q .; then
  echo "Aviso: no se detectó una plantilla Android en $TEMPLATES_DIR." >&2
  echo "Instálala desde Godot: Editor > Manage Export Templates, o copia la plantilla de la misma versión de Godot." >&2
fi

mkdir -p "$OUT_DIR"
rm -f "$OUT_APK"

"$GODOT_BIN" --headless --path "$ROOT" --editor --quit >/dev/null
"$GODOT_BIN" --headless --path "$ROOT" --export-debug "Android" "$OUT_APK"

[[ -s "$OUT_APK" ]] || fail "Godot terminó sin producir el APK esperado: $OUT_APK"
echo "APK generado: $OUT_APK"
