# Por dentro

## El disco

Son 720 KB con dos cosas mezcladas:

| Sectores | Qué hay |
|---|---|
| 0 | el arranque: carga el sistema de los sectores 1408 en adelante |
| 1 a 13 | la lista de ficheros |
| 14 a 435 | los ficheros de los tres juegos de Sum, y NYAN.DAT con las rondas del usuario |
| 640 a 703 | Nyanpi: el juego y sus dibujos |
| 704 a 725 | la portada, los menús y el editor |
| 736 a 797 | las 40 rondas: 768 bytes cada una, 24 filas de 32 casillas |
| 800 a 855 | la pantalla de elegir gato y los otros gatos |
| 1376 a 1398 | el menú provisional |
| 1408 a 1435 | DMSYS, el sistema de Compile, con su motor de sonido |
| 1439 | la ronda a la que has llegado |

Nyanpi no usa los ficheros: pide sectores. Por eso caben los dos en el mismo disco.

## Los volcados

Hay cinco volcados del disco original y tres traducciones al inglés. **Todos llevan el mismo programa, sector a sector**, también los que van rotulados como el número 3 de *Disc Station Deluxe*. El que en las colecciones se llama «Nyanpi (1989)» es ese mismo disco: no hay dos versiones ni más niveles.

Solo cambian tres cosas, y las tres las escribe el juego al usarlo:

| Volcado | NYAN.DAT, su fecha | Rondas del usuario | Ronda guardada |
|---|---|---|---|
| **el de aquí** | **12 de octubre de 1990** | nueve del juego y una más | 3 |
| el otro «de 1989» | 2 de junio de 1991 | una hecha por alguien | 17 |
| Disc Station Deluxe | 23 de junio de 1991 | dos hechas por alguien | 3 |
| Disc Station Deluxe, disco 1 de 2 | 13 de septiembre de 1991 | dos hechas por alguien | 21 |
| Disc Station Deluxe, alternativo | 13 de junio de 2049 (un reloj mal puesto) | vacías | 40 |

Hemos usado el primero porque es el que no ha guardado nadie: la fecha de sus rondas es la de cuando se hizo el disco.

**El año.** Nyanpi no lo dice en pantalla. Los ficheros del disco van de julio de 1989 a octubre de 1990, y por eso ponemos 1990. Dos de los juegos de Sum sí lo dicen: ©1989 SUM SOFT.

Las traducciones cambian 36 sectores: la portada, la pantalla de elegir gato y unos pocos rótulos.

## Las piezas

| Listado | Dónde se ejecuta | Bytes | Qué es |
|---|---|---|---|
| `src/arranque.asm` | `0xC000` | 512 | el sector de arranque |
| `src/juego.asm` | `0x4000` | 16.384 | Nyanpi: el juego |
| `src/menu.asm` | `0x8000` | 11.264 | Nyanpi: la portada, los menús y el editor |
| `src/serie.asm` | `0x4000` | 11.776 | el menú provisional de la serie Sum |
| `src/dmsys.asm` | `0x0100` | 4.017 | DMSYS, el sistema |
| `src/residente.asm` | `0xC000` | 634 | lo que DMSYS deja siempre en la memoria |
| `src/psg.asm` | `0x132B` | 27 | DMSYS: callar el PSG |
| `src/gancho.asm` | `0xC700` | 13 | DMSYS: el enganche de la música |
| `src/sonido.asm` | `0x1353` | 9.645 | DMSYS: el motor de sonido |
| `src/forever.asm` | `0x9800` | 3.422 | Sum the Forever |
| `src/submarino.asm` | `0xA000` | 11.582 | Summarine 707 |
| `src/sum_carga.asm` | `0xB000` | 5.000 | Sum the Forever: pone la música |
| `src/sum_puente.asm` | `0xDD00` | 251 | el puente hacia su motor |
| `src/sum_motor.asm` | `0x4000` | 3.958 | su motor de música |
| `src/sub_carga.asm` | `0xC000` | 66 | Summarine 707: pone la música |
| `src/sub_puente.asm` | `0xDD00` | 75 | el puente hacia su motor |
| `src/sub_motor.asm` | `0x4000` | 6.044 | su motor y su partitura |


## Las cifras de los listados

| | |
|---|---|
| Bytes de los listados | 84.670 |
| Código | 34.455 |
| Datos con nombre | 50.215 |
| Instrucciones | 17.730 |
| Comentadas | 8.207 (46,3 %) |
| ... escritas a mano | 1.438 |
| ... copiadas de otros discos de Compile, donde el código es el mismo | 2.472 |
| ... automáticas, a partir de los nombres | 4.297 |

## Cómo va por dentro

Las rutinas principales de `src/juego.asm`:

| Rutina | Qué hace |
|---|---|
| `parte` (0x40BF) | salta a la parte del juego que toque |
| `bucle` (0x4172) | un cuadro de la partida |
| `interrupcion` (0x4293) | sprites, colores y música |
| `gato` (0x4322) | el gato |
| `gato_sube` (0x43B6) | el salto |
| `choca` (0x48B9) | qué tiene delante y debajo |
| `torno` (0x4991) | un torno empujado |
| `brazo` (0x4B76) | un brazo que gira |
| `pinta_ronda` (0x556D) | pinta el mapa y cuenta los ovillos |
| `guarda_ronda` (0x5220) | apunta en el disco hasta dónde has llegado |

- **Los tornos** son tareas: al empujar uno se crea una por brazo, y cada una borra el suyo del mapa, lo dibuja en tres posturas y lo escribe en su sitio nuevo.
- **DMSYS** es el sistema que Compile usaba en sus discos. En su cabecera dice v2.2 y en su menú, v2.51.
- **El motor de música de *Sum the Forever*** guarda las partituras en la memoria de vídeo, porque en la otra no caben.

## Fallos que no se notan

- Al entrar en el editor, el juego quiere saltar a `0x8003` y salta a `0x8002`. Ahí cae en el último byte de la instrucción de antes, que resulta ser una suma inofensiva, y sigue bien.
- El menú provisional, cargado con el sistema de este disco, se cuelga: espera la memoria puesta de otra manera.

## Las comprobaciones

- Los 17 listados reensamblan a sus bytes, los cinco programas en BASIC se vuelven a montar desde el texto, y con todo ello **el disco sale igual, byte a byte**.
- Cada uno de sus 737.280 bytes tiene dicho qué es.
- Las 41 rondas dibujadas aquí son iguales, punto por punto, a lo que el juego deja en la memoria de vídeo.
- Las 40 soluciones están jugadas enteras en el emulador, con las teclas, hasta que el juego da la ronda por acabada.
