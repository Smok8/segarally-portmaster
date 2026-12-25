# 🏁🌲 Sega Rally Championship v1.5 para PortMaster (BYOF)

El arcade **Model 2A de 1995** recompilado **nativo** para consolas H700: sin emulador MAME de por medio. Desert, Forest, Mountain y Lakeside como en el mueble, con su tacto de superficies y el copiloto cantando las curvas. 🚗💨

| Portada | En carrera | En carrera |
| :---: | :---: | :---: |
| [![Portada](screenshots/cover.png)](screenshots/cover.png) | [![En carrera](screenshots/screenshot-1.png)](screenshots/screenshot-1.png) | [![En carrera](screenshots/screenshot-2.png)](screenshots/screenshot-2.png) |

*Capturas in-game del juego original acreditadas a Gaming World y SegaSaturno; la portada es arte del port. En la consola se ve a 640×480, con render interno x2 por defecto.*

## 📥 Descarga

**[⬇️ Descargar segarally-v1.5.zip](https://github.com/Smok8/segarally-portmaster/releases/download/v1.5/segarally-v1.5.zip)** — release v1.5 normal y visible, con la guía de ROM como asset extra.

MD5: `7d316c70c438a68c5e8d4f1877ea2863` · SHA-256: `e8f8f131662f43a6edbc2517c7629dedeef06e7e417b2515ce6e089ee1df355b` · Tamaño: 2132626 bytes

## ✨ Qué trae

- ✅ Render interno **x2 por defecto** (992×768 → panel 640×480), cambiable a x1/x3 en vivo
- ✅ Menú **Select+Y**: resolución, CRT, filtro, contador FPS y **TEST ARCADE** de la máquina, todo con cruceta y guardado en `segarally/conf/port.cfg`
- ✅ Selección de modo y coche con cruceta izq/der por pasos, centro incluido
- ✅ Sombras del coche corregidas y log de rendimiento en `ports/segarally/log.txt`
- ✅ Lanzador que extrae solo lo que necesita de tu set MAME, también sets fusionados con clon Rev B

## 📥 Instalación (BYOF, sin ROMs dentro)

No se incluye ningún dato del juego: necesitas tu propio set MAME legal.

1. Copia `segarally-v1.5.zip` a `ports/autoinstall` de la SD, abre PortMaster y se instala solo. Instalar encima no borra tus ROMs ni tu configuración.
2. Pon tu set en `ports/segarally/roms/`: `srallyc.zip` fusionado (con clon `srallycb/` Rev B) o `srallyc.zip` + `srallycb.zip` separados. Un set solo Rev C no sirve.
3. Lanza **SegaRally**. **SegaRallyPractice** es un atajo opcional a Desert.

Guía completa y errores típicos en [GUIA-ROM.md](GUIA-ROM.md).

## 🎮 Controles

- **Select:** moneda · **Cruceta izq/der:** elige modo/coche · **Start:** confirma
- **B:** acelera · **A:** frena · **X:** vista · **Y:** freno fuerte
- **L1/R1:** marchas · **Select+Y:** configuración · **Select+X:** test arcade · **Select+Start:** salir
- Dirección también con stick izquierdo; R2 acelera y L2 frena como alternativa.

## 🔧 Cómo se ha hecho

Todo el proceso, versión a versión, en [COMO-SE-HIZO.md](COMO-SE-HIZO.md): FBO interno con supersampling x1/x2/x3, overlay propio para el menú, z-fighting de las sombras checker, latch del volante para seleccionar modo/coche y extracción de sets MAME fusionados. Compilación en [BUILD.md](BUILD.md), parche completo en `parches-codigo/` y paquete sin binarios ni ROMs en `package/`.

Base: [SegaRallyArm](https://github.com/DanimanX/SegaRallyArm) sobre [segarally95-recomp](https://github.com/xandoxan65/segarally95-recomp), recompilación estática Model 2A con capa GLES2 para Mali fbdev/Knulli. Licencia del proyecto base sin aclarar; datos del juego nunca incluidos.

⚠️ Honesto: 1 jugador (el arcade era un jugador por cabina), en inglés, ROCKNIX sin verificar. En RG40XX H/Knulli: menús 53-57 fps, carrera x2 ~32-34 fps (cuello CPU; el arcade original iba a 57,5). La v1.5 solo mueve el menú de configuración y achica el contador FPS respecto a la v1.4 probada en hardware.
