# Sega Rally Championship v1.5 — cómo se hizo

Base: DanimanX/SegaRallyArm commit 83e13cb (recompilación estática
Model 2A de xandoxan65/segarally95-recomp), GLES2, SDL2 firmware.
Licencia base sin aclarar; BYOF, sin ROMs en ningún zip.

## Nuestros cambios (parche sobre 83e13cb)
- `platform/arm64/gpu_gles.c`: FBO interno siempre; x1=496×384,
  x2=992×768 (SEGARALLY_SCALE, defecto 2), present lineal al viewport
  4:3 del panel (640×480 RG40XX, centrado en 720×480). Depth24+stencil8
  con fallback depth16. Stats cada 2 s con escala/fps/peor frame/ms.
  Buffer de sheets reutilizado (sin malloc 2 MiB por re-subida).
- `platform/arm64/controls.c`: L1/R1 solo marchas (upstream también
  freno/gas), arriba/abajo fuera de pedales, Y freno fuerte+gas cortado
  (arcade sin freno de mano), stick deadzone 0.12 reescalada+curva.
- Launcher propio: extracción automática a roms/srallyc-b (upstream
  promete zip pero solo lee sueltos; el set válido es Rev B srallycb,
  CRC en model2_rom_check.c). v1.1: sets MAME fusionados —el
  srallyc.zip de Smok extrajo Rev C en raíz y Rev B en subcarpeta
  srallycb/, v1 solo buscaba epr-17888b.12 en raíz y abortaba sin
  lanzar el binario—: ahora extrae padre y clon y superpone
  srallycb/* sobre la raíz, también si ya estaba extraído de v1.
  Dos lanzadores: SegaRally normal y SegaRallyPractice (--practice,
  atajo a Desert), mismo binario. Detección
  Knulli=mali / ROCKNIX=kmsdrm sin pisar PortMaster, conf/x1, governor
  performance con restauración, log+log-anterior, práctica opcional.
- port.json v4 exp:false, cover 640×480 raíz y segarally/, gameinfo
  ./segarally/cover.png, players 1.

## Build
`tools/build-arm64.sh` del repo (zig 0.17, target aarch64 glibc 2.28,
cortex_a53, -O3, stubs SDL2/GLESv2 de enlace con lld). Binario
aarch64, NEEDED libSDL2-2.0.so.0/libGLESv2.so.2/libm/libc/libpthread,
GLIBC máx 2.27, PLT con relocalizaciones (42 SDL). Smoke QEMU --help OK
con stubs; no prueba Mali/fps/mando. Sin probar en RG real.

## Probar
Completa a autoinstall, srallycb.zip a ports/segarally/roms/, lanzar,
campeonato entero x2, log sin relanzar; repetir con conf/x1 y comparar
líneas gpu_gles stats. Foto si imagen rara (bandas, estirado, negro).

## v1.2 (log RG40XX H/Knulli de Smok, 2026-12-25)
Medido: menús 57,5 fps; carrera x2 media ~30 (27–36), cpu_ms ~20 +
submit ~8, swap 0,5–8. Cuello CPU (i960 recompilado), no Mali.
sheet_reups/lut_* eran acumulados, no por ventana; ahora por ventana.
- Menú práctica inseleccionable: el arcade lee posición del volante
  al pulsar Start y nuestro muelle autocentraba la cruceta en
  <0,3 s → volvía a campeonato. Fuera de carrera (race_go=0) la
  cruceta fija volante a tope izq/der (latch), stick >0,5 igual;
  al entrar en carrera se centra. in_menu del poll es in_test.
- Sombras/mancha: sólidos checker coplanares con carretera texturada
  sin polygon offset (solo cutouts lo tenían) → z-fighting, la
  carretera comía la sombra a parches. Pass A ahora LEQUAL +
  PolygonOffset(-2,-2). Damero checker por gl_FragCoord/scale
  (celda = píxel arcade, no píxel FBO) en solid+cutout (u_checker).
  Mancha negra cielo sin foto: sospechosa misma familia
  (sólido/cutout coplanar); si sigue, foto+log y comparar x1.
- Menú configuración Select+Y (Select solo sigue moneda; Y suprime
  coin): pausa vía sys24_viewer_flip (while menu_open, redraw
  present+overlay y swap cada iteración, sin flicker fbdev).
  Opciones persistentes conf/port.cfg: scale x1/x2/x3 en vivo
  (begin_frame lee config, fbo_ensure redimensiona), CRT scanlines
  en shader present (u_crt solo present, tiles internos a 0),
  filtro lineal/nearest en present, aspecto 4:3/completo (viewer
  ya no impone host aspect), contador fps overlay, volumen
  0–100 escalando muestras en callback SDL
  (model2_snd_host_set_volume), entrada a menú test arcade
  (dificultad vive ahí; pulso TEST 250 ms). Overlay fuente 3x5
  propia con quads sólidos en NDC, sin assets.
- Caché LUT paletas 2048→8192 filas, hash 4096→16384, wipe
  >1000→>6000 (lut_built acumulado 159k en la sesión).
- Launcher: SEGARALLY_CONF_DIR, escala inicial desde
  conf/port.cfg > conf/x1 legacy > x2.

## v1.3 (logs Smok 2026-12-25 19:05)
- Log sin linea config menu: Select+Y fisico era SDL X -> test arcade.
  Swap A<->B X<->Y a etiquetas Nintendo en controls.c.
- Menu simplificado 4 opciones, A cambia, B/Start cierra, stick navega,
  log index. Aspecto/volumen/test fuera del menu (test sigue Select+X).
- Coche: arriba/abajo fuera de carrera = accel/brake analogicos.
- Sombras: checker solids bucket propio tras textured road, depth
  LEQUAL sin escritura offset -4; cutout offset -1->-4. Causa v1.2:
  checker solids en bucket 0 antes de carretera, LEQUAL los tapaba.
- gameinfo.xml descripcion v1 corregida a v1.3.

## v1.4 (logs Smok 2026-12-25 19:24)
- Log v1.3: menú config sí abrió/cambió x1/x2/x3/CRT/filtro/fps;
  carrera x2 ~32-34, x1 ~35, menús 53-57, cuello CPU, salida 0.
  Sin línea de test: combo no registrado/no alcanzado.
- Menú overlay compacto tipo FPS (texto 0.022, caja ±0.50,
  pie corto): v1.3 desbordaba por texto 0.030 y pie largo.
- TEST ARCADE como 5ª opción del menú Select+Y (pulso TEST
  250 ms) + Select+X directo con log; en test, SERVICE1 con
  cruceta abajo/izq/der y confirmación arriba/A.
- A/B como prefería Smok (v1.2): B físico acelera, A frena;
  X vista, Y freno fuerte, Select+Y config, Select+X test.
  En menú config A cambia y B sale.
- Selección coche: pasos discretos de volante -1,-.5,0,.5,1 por
  toque de cruceta/stick. El latch a extremos hacía inseleccionable
  el coche central. Pedales menú por pulso 140 ms, no mantenidos.

## v1.5 final (Smok 2026-12-25 19:37)
- Cruceta izq/der selecciona ya todo en menús del juego (confirmado).
- UI: CONFIGURACION x -0.27 -> -0.34 (más a la izquierda),
  contador FPS px 0.022 -> 0.015 con caja más pequeña.
- Cover rehecha entera 640x480 (la anterior recortaba título/v1)
  y portada publicar 1280x720. Post SE PUEDE PUBLICAR a petición
  de Smok, que lo prueba aunque no publique. Honesto: 1P,
  inglés, BYOF, ROCKNIX sin verificar, licencia base sin aclarar
 .
- Rendimiento RG40XX H/Knulli: menús 53-57, carrera x2 ~32-34,
  x1 ~35, cuello CPU.
