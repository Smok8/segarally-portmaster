# Guía ROM — Sega Rally Championship v1.5 (BYOF)

El zip **no incluye ROMs**. Necesitas tu propio set MAME legal.

## Qué poner
En `ports/segarally/roms/` deja una de estas opciones:

1. `srallyc.zip` fusionado, con subcarpeta `srallycb/` dentro
   (la Rev B que recompila el código), o
2. `srallyc.zip` + `srallycb.zip` separados.

Al primer arranque el lanzador extrae y superpone la Rev B en
`roms/srallyc-b/`. No borres tu zip original; si mueves la carpeta,
vuelve a lanzar y se regenera lo extraído.

## Errores típicos
- «Faltan ROMs»: falta el clon Rev B (`srallycb`), un set solo
  Rev C no sirve.
- Pantalla negra al instante: revisa `ports/segarally/log.txt`
  sin relanzar y comprueba que el zip está en `roms/`, no en
  `segarally/` a secas.
- No metas ROMs dentro del zip del port para compartirlo: BYOF.

## Controles rápidos
Select moneda · cruceta izq/der elige modo/coche · Start confirma ·
B acelera · A frena · X vista · Y freno fuerte · L1/R1 marchas ·
Select+Y configuración · Select+X test arcade · Select+Start salir.
