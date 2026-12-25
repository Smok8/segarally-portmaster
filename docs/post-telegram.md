# 🏁🌲 Sega Rally Championship (arcade 1995) — v1.5 · SE PUEDE PUBLICAR

![Portada](portada-publicar-segarally-v1.5-final.png)

El arcade Model 2A de 1995, recompilado nativo para nuestras RG
H700, sin emulador MAME de por medio. Desert, Forest, Mountain y
Lakeside como en el mueble, con su tacto de superficies y el
copiloto cantando las curvas. 🚗💨

✨ Qué trae esta versión
- Render interno x2 por defecto (992×768 → panel 640×480),
  cambiable a x1/x3 en vivo.
- Menú **Select+Y**: resolución, CRT, filtro, contador FPS
  y **TEST ARCADE** de la máquina, todo con cruceta y guardado.
- Selección de modo y coche con cruceta izq/der, centro incluido.
- Sombras del coche corregidas y log de rendimiento en
  `ports/segarally/log.txt`.

🎮 Controles
Select moneda · cruceta izq/der elige · Start confirma ·
**B acelera · A frena** · X vista · Y freno fuerte ·
L1/R1 marchas · Select+Y configuración · Select+X test ·
Select+Start salir.

📦 Instalación (BYOF, sin ROMs dentro)
Zip completo a **autoinstall**. Pon tu set MAME propio
`srallyc.zip` fusionado (con clon `srallycb/` Rev B) o
`srallyc.zip`+`srallycb.zip` en `ports/segarally/roms/` y lanza
**SegaRally**. El lanzador extrae solo lo que necesita.
Parche v1.4→v1.5 encima de `ports/` si ya lo tenías.

🔧 Técnica en corto: recompilación estática Model 2A
(SegaRallyArm) con nuestra capa GLES2 para Mali fbdev/Knulli,
FBO interno con supersampling y overlay propio.
En RG40XX H/Knulli: menús 53-57 fps, carrera x2 ~32-34 fps
(cuello CPU, el arcade original iba a 57,5).

⚠️ Honesto: 1 jugador (el arcade era un jugador por cabina),
en inglés, ROCKNIX sin verificar. Licencia del proyecto base sin aclarar.

🔗 En qué nos basamos
- SegaRallyArm: https://github.com/DanimanX/SegaRallyArm
- segarally95-recomp: https://github.com/xandoxan65/segarally95-recomp

SHA-256 completa v1.5:
`6b6c2cdf4aabfde66eabf183d6f16f7b690ff76e9a22c183335e0b6be58c6be0`
