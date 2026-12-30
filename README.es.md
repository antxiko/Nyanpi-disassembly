# Nyanpi - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Nyanpi** (Compile, 1990) para MSX, un disquete MSX2.

- **100 %** del binario explicado: 34.455 bytes de código y 50.215 de datos con nombre; ni un byte sin asignar.
- **46,3 %** de las instrucciones comentadas, 1.944 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las 40 rondas dibujadas, y **cómo se pasa cada una**, jugada en el emulador: [LAS RONDAS](docs/es/LAS-RONDAS.md) y [MÁS RONDAS](docs/es/MAS-RONDAS.md).
- Los tres juegos de Sum que van en el mismo disco: [LOS JUEGOS DE SUM](docs/es/LOS-JUEGOS-DE-SUM.md).
- El menú provisional, el truco de CTRL+S+U+M y el manual que se quedó en sectores libres: [SECRETOS](docs/es/SECRETOS.md).

La web: <https://antxiko.github.io/Nyanpi-disassembly/es/>
(en inglés: <https://antxiko.github.io/Nyanpi-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `nyanpi.dsk` (sha1 `eaaecb04...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
