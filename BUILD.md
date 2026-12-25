# BUILD — Sega Rally Championship v1.5

Base: DanimanX/SegaRallyArm commit `83e13cb`
https://github.com/DanimanX/SegaRallyArm
sobre xandoxan65/segarally95-recomp
https://github.com/xandoxan65/segarally95-recomp

## Compilar
```sh
git clone https://github.com/DanimanX/SegaRallyArm
cd SegaRallyArm && git checkout 83e13cb
git apply parche-segarally-v1.5.patch
bash tools/build-arm64.sh
# binario: build-arm64/segarally.aarch64
```
El script usa zig 0.17, target aarch64 glibc 2.28, cortex_a53, -O3,
stubs SDL2/GLESv2 de enlace. GLIBC máximo del binario: 2.27.
Dependencias en consola: SDL2 y GLESv2 del firmware.

## Empaquetar
`package/` de este repo es el árbol del zip: lanzadores en raíz,
`segarally/` con binario, cover, port.json (version 4, exp:false),
README y carpetas vacías `conf/` y `roms/`. Sin ROMs, sin
COMO-SE-HIZO dentro del zip jugable, cero symlinks, ejecutables
con bit +x dentro del zip.

## Verificación v1.5
unzip -t OK, bash -n lanzadores, smoke QEMU --help, hashes en el
post. Hardware: RG40XX H/Knulli probado en hardware hasta v1.4;
v1.5 solo mueve CONFIGURACION a la izquierda y achica el FPS.
ROCKNIX sin verificar. Licencia base sin aclarar.
