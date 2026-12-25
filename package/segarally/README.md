# Sega Rally Championship (arcade 1995) — v1.5 para PortMaster/H700

El arcade Model 2A recompilado nativo aarch64/GLES2 (base SegaRallyArm),
con nuestra capa: **menú simple Select+Y**, render interno x1/x2/x3,
log de fps y launcher que extrae tus ROMs solo. 1 jugador, inglés.

## Instalación (BYOF, sin ROMs dentro)
1. Zip completo a **autoinstall** (no borra ROMs ni conf), o parche
   v1.4→v1.5 encima de `ports/`.
2. Tu set MAME propio en `ports/segarally/roms/`: `srallyc.zip`
   fusionado (clon `srallycb/` Rev B) o `srallyc.zip`+`srallycb.zip`.
3. Lanza **SegaRally**. SegaRallyPractice es atajo opcional a Desert.

## Controles (etiquetas Nintendo de la RG)
- Dirección: stick izquierdo o cruceta izq/der
- **B o R2: acelerar · A o L2: frenar** () · Y: freno fuerte
- X: vista · L1/R1: marchas · Select: moneda · Start: confirmar
- Menús arcade: **cruceta izq/der por pasos** (-1 a +1, centro
  incluido) elige modo/coche y se queda fijo; toques, no mantener.
  **Cruceta arriba/abajo = pedales por toque** para cambio/coche.
  Start confirma. Stick igual por toques.
- **Select+Y: configuración** (incluye TEST ARCADE) ·
  Select+X: test arcade directo · Select+Start: salir
- Dentro del test: cruceta abajo/izq/der mueve, arriba o A confirma.

## Menú Select+Y (5 cosas, pequeño)
Arriba/abajo elige · izq/der o A cambia · B o Start sale.
- Resolución x1/x2/x3 · CRT · Filtro · FPS · TEST ARCADE (A abre)
Se guarda en `segarally/conf/port.cfg`.

## Gráficos: original vs artefacto
El aspecto Model 2 original ya es así: texturas duras sin filtrar,
pop-in, damero en transparencias/sombras y 496x384. Eso no es fallo.
Artefacto nuestro era la sombra del coche comida a parches y la
mancha negra en el cielo: v1.3+ dibuja las sombras checker después
de la carretera. Si la mancha sigue, foto + log sin relanzar.

## Rendimiento (RG40XX H/Knulli, logs de hardware)
Menús 53-57 fps; carrera x2 ~32-34, x1 ~35, cuello CPU (logs v1.3).
`ports/segarally/log.txt` trae stats cada 2 s.

ROCKNIX sin verificar. Licencia base sin aclarar.
