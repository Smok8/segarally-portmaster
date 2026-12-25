#!/bin/bash
# Sega Rally Championship (arcade 1995) v1.4 - PortMaster H700
# Nativo aarch64/GLES2 desde SegaRallyArm, BYOF srallycb/srallyc.
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then controlfolder="$XDG_DATA_HOME/PortMaster"
else controlfolder="/roms/ports/PortMaster"; fi
[ -f "$controlfolder/control.txt" ] && source "$controlfolder/control.txt"
[ -n "$CFW_NAME" ] && [ -f "$controlfolder/mod_${CFW_NAME}.txt" ] && source "$controlfolder/mod_${CFW_NAME}.txt"
command -v get_controls >/dev/null 2>&1 && get_controls

GAMEDIR="$(cd "$(dirname "$0")" && pwd)/segarally"
[ -d "$GAMEDIR" ] || GAMEDIR="/$directory/ports/segarally"
mkdir -p "$GAMEDIR/roms/srallyc-b" "$GAMEDIR/conf"
cd "$GAMEDIR" || exit 1
[ -f log.txt ] && cp -f log.txt log-anterior.txt
exec > log.txt 2>&1
echo "=== Sega Rally Championship v1.4 (Model 2A recompilado) ==="
echo "Fecha: $(date)  CFW: ${CFW_NAME:-desconocido}  Pantalla: ${DISPLAY_WIDTH:-?}x${DISPLAY_HEIGHT:-?}  Arch: $(uname -m)"

# Config persistente conf/port.cfg (menu Select+Y en el juego):
# scale/crt/filter/aspect/show_fps/volume. Legacy conf/x1 sigue valiendo.
export SEGARALLY_CONF_DIR="$GAMEDIR/conf"
SEGARALLY_SCALE=2
[ -f conf/x1 ] && SEGARALLY_SCALE=1
if [ -f conf/port.cfg ]; then
  v=$(sed -n 's/^scale=\([123]\).*/\1/p' conf/port.cfg | head -1)
  [ -n "$v" ] && SEGARALLY_SCALE=$v
fi
export SEGARALLY_SCALE
echo "Escala interna: x$SEGARALLY_SCALE (menu Select+Y: resolucion x1/x2/x3, CRT, filtro, fps)"

# Driver de video segun firmware (no pisar si PortMaster ya lo puso)
case "$CFW_NAME" in
  knulli|Knulli) export SDL_VIDEODRIVER="${SDL_VIDEODRIVER:-mali}" ;;
  rocknix|ROCKNIX) export SDL_VIDEODRIVER="${SDL_VIDEODRIVER:-kmsdrm}" ;;
esac
echo "SDL_VIDEODRIVER=${SDL_VIDEODRIVER:-defecto}"
[ -n "$sdl_controllerconfig" ] && export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export HOME="$GAMEDIR/conf" SEGAMOD2_GLES=1 SEGAMOD2_ROOT="$GAMEDIR"
export SEGAMOD2_ROM_DIR="$GAMEDIR/roms/srallyc-b" SEGAMOD2_FULLSCREEN=1

# ROMs BYOF: extraer zip propio si aun no esta extraido (upstream solo lee
# archivos sueltos; su README promete zip pero el codigo no lo abre).
# OJO sets MAME fusionados: srallyc.zip (padre Rev C) guarda los archivos
# que cambian en subcarpetas por clon (srallycb/ = Rev B, la que recompila
# el codigo). Hay que superponer srallycb/* sobre la raiz; v1 no lo hacia
# y decia "faltan ROMs" con las ROMs ya extraidas (log de hardware).
extract_zip() {
  echo "Extrayendo tu $1 a roms/srallyc-b/ ..."
  if command -v unzip >/dev/null 2>&1; then unzip -o -q "$1" -d roms/srallyc-b/
  elif command -v busybox >/dev/null 2>&1; then busybox unzip -o "$1" -d roms/srallyc-b/
  elif command -v python3 >/dev/null 2>&1; then python3 -c "import zipfile,sys; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])" "$1" roms/srallyc-b/
  else echo "ERROR: no hay unzip ni python3 para extraer $1"; fi
}
normalize_roms() {
  # Clon Rev B en subcarpeta (set fusionado ya extraido o recien extraido)
  for d in roms/srallyc-b/srallycb roms/srallycb; do
    if [ -f "$d/epr-17888b.12" ]; then
      echo "Set fusionado detectado: superponiendo $d/ (Rev B) sobre roms/srallyc-b/"
      cp -f "$d"/* roms/srallyc-b/ 2>/dev/null || true
    fi
  done
  # Extraccion con carpeta contenedora repetida
  if [ ! -f roms/srallyc-b/epr-17888b.12 ] && [ -f roms/srallyc-b/srallyc-b/epr-17888b.12 ]; then
    cp -f roms/srallyc-b/srallyc-b/* roms/srallyc-b/ 2>/dev/null || true
  fi
}
normalize_roms
if [ ! -f roms/srallyc-b/epr-17888b.12 ]; then
  # Padre primero (archivos comunes) y clon Rev B despues (superpone),
  # para sets separados srallyc.zip + srallycb.zip y para fusionados.
  [ -f roms/srallyc.zip ] && extract_zip roms/srallyc.zip
  normalize_roms
  [ -f roms/srallycb.zip ] && extract_zip roms/srallycb.zip
  normalize_roms
  # Archivos sueltos puestos directamente en roms/
  if [ ! -f roms/srallyc-b/epr-17888b.12 ] && [ -f roms/epr-17888b.12 ]; then
    cp roms/*.1* roms/*.2* roms/*.3* roms/srallyc-b/ 2>/dev/null || true
  fi
fi
if [ ! -f roms/srallyc-b/epr-17888b.12 ]; then
  if [ -f roms/srallyc-b/epr-17888c.12 ]; then
    echo "ERROR: tu set es Rev C (epr-17888c) y no trae la Rev B que recompila"
    echo "el codigo (epr-17888b). Pon un srallyc.zip fusionado con clon"
    echo "srallycb, o srallyc.zip + srallycb.zip, en ports/segarally/roms/."
  else
    echo "ERROR: faltan tus ROMs. Pon tu srallyc.zip fusionado (con clon Rev B)"
    echo "o srallyc.zip + srallycb.zip en ports/segarally/roms/ y relanza."
  fi
  ls -la roms/ roms/srallyc-b/ roms/srallyc-b/srallycb/ 2>/dev/null
  exit 1
fi
echo "ROMs detectadas en roms/srallyc-b/"

chmod +x segarally.aarch64 2>/dev/null || true
ORIG_GOV=""
if [ -w /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor ]; then
  ORIG_GOV=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null || true)
  for g in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo performance > "$g" 2>/dev/null || true; done
  echo "Governor: $ORIG_GOV -> performance"
fi
command -v pm_platform_helper >/dev/null 2>&1 && pm_platform_helper "$GAMEDIR/segarally.aarch64" >/dev/null 2>&1 || true
ARGS=(--data-dir "$GAMEDIR" --fullscreen --aspect 4:3)
[ -n "$SEGARALLY_PRACTICE" ] && ARGS+=(--practice)
echo "Lanzando: ./segarally.aarch64 ${ARGS[*]}"
./segarally.aarch64 "${ARGS[@]}"
RC=$?
echo "Sega Rally exit code: $RC"
if [ -n "$ORIG_GOV" ]; then
  for g in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do echo "$ORIG_GOV" > "$g" 2>/dev/null || true; done
fi
command -v pm_finish >/dev/null 2>&1 && pm_finish >/dev/null 2>&1 || true
exit $RC
