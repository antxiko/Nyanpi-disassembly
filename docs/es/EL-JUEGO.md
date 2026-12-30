# El juego

*Nyanpi* (にゃんぴ) es un juego de pensar de Compile para MSX2. Llevas un gato por una pantalla fija: hay que **coger todos los ovillos amarillos y llegar al cubo de basura**. Son 40 rondas, cada una de una pantalla.

![la portada](../imagenes/portada.png)

El juego no dice qué son las bolas amarillas; las llamamos ovillos por el hilo blanco que les cuelga.

## Los mandos

| | Teclado | Mando |
|---|---|---|
| andar | izquierda y derecha | la palanca |
| saltar | **Z** o la barra, y con ella apretada, izquierda o derecha | el segundo botón y la palanca |
| pasar junto a un torno **sin empujarlo** | **X** o SHIFT, apretada | el primer botón |
| empezar otra vez la ronda | ESC | |
| volver a la portada | STOP | |

## Las reglas

El gato ocupa dos casillas de ancho por dos de alto, y todo va por casillas de ocho puntos.

- **Andar.** Un paso es una casilla. Si no hay suelo, cae hasta que lo haya; mientras cae no se le puede mover.
- **Saltar no sirve para cruzar huecos.** Es para subirse a cosas: el gato sube recto, pegado a lo que tenga al lado, y en cuanto pasa por encima se mete una casilla. Sube como mucho tres casillas. Si al lado no hay nada, baja donde estaba.
- **Los ovillos.** Son macizos: el gato no los atraviesa, y se puede subir encima. Para coger uno hay que darle de lado y **a la misma altura**; desde una casilla más arriba o más abajo no se coge.
- **El cubo.** Con todos los ovillos cogidos, tocarlo acaba la ronda. En las rondas sin cubo se acaba al coger el último.
- **No se puede morir** ni hay tiempo. Lo que sí puede pasar es quedarse encerrado, y para eso está ESC.

| | |
|---|---|
| ![coger ovillos](../imagenes/ovillos.gif) | ![subirse a algo](../imagenes/salto.gif) |

## Los tornos

Las barras grises que giran son tornos: un eje con uno a cuatro brazos, de dos casillas cada uno. Es lo que hace difícil el juego.

![empujar tornos](../imagenes/torno.gif)

*La ronda 10, a partir de la jugada 20. A las rondas de estas páginas hemos entrado escribiendo su número en la memoria.*

- Se empujan **andando contra un brazo que esté de pie**. Los brazos tumbados son suelo.
- Cada empujón es **un cuarto de vuelta**, con todos los brazos a la vez.
- Si se empuja el brazo de arriba, gira hacia donde andas; si se empuja el de abajo, al revés.
- **El gato pasa con él**: avanza tres casillas de golpe. Solo se queda quieto si toca nada más que la punta del brazo: con los pies en el de arriba o con la cabeza en el de abajo.
- Si el gato tiene delante el eje, no pasa nada: hay que estar a la altura de los brazos.
- **Si algún brazo no tiene sitio, no gira nada** y el gato tampoco se mueve. El sitio que necesita cada brazo es un rectángulo de dos por tres casillas hacia donde va: ni paredes, ni ovillos, ni otro torno.
- Al gato no lo mira: no estorba.

Todo esto está leído en el programa (de `0x4991` a `0x504D` de `src/juego.asm`). Con estas reglas hemos escrito un buscador que da la solución de cada ronda, y las 40 funcionan en el emulador.

## Los ocho gatos

Antes de empezar se elige gato (ねこを選んでね, «elige un gato»). Solo cambia el dibujo.

| | |
|---|---|
| ![elegir gato](../imagenes/elige_gato.png) | ![los ocho gatos](../imagenes/gatos.gif) |

Si lo dejas quieto cuatro segundos, se sienta y mueve la cola.

![el gato, sentado](../imagenes/sentado.gif)

## Seguir por donde ibas

El juego apunta en el disco la ronda más alta a la que has llegado. La próxima vez puedes empezar por esa o por cualquiera de antes. No hay claves.

![elegir ronda](../imagenes/elige_ronda.png)

## El final

Al pasar la ronda 40 salen los nombres. Cada uno va con un gato.

![los nombres](../imagenes/nombres.gif)

*Para llegar hemos escrito en la memoria la ronda 41.*

| | |
|---|---|
| Director | PAC |
| Programmer | Ryu Ohmori |
| Graphic designer | PAC |
| Sound composer | MATS |
| Special thanks to | Wani Tawarayama, Hex Kamiya, Machami, Shino P |
| Producer | Moo Niitani |
| Presented by | Compile |
