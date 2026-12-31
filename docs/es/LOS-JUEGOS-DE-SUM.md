# Los juegos de Sum

En el mismo disco hay tres juegos más, y no se ven al arrancar. Son de la **serie Sum**: juegos cortos en broma que Compile metía en su revista en disco, *Disc Station*, con un personaje que se llama サム, «Sum». Nyanpi era el **disco 1 del número 3 de *Disc Station Deluxe***; el disco 2, *Sum Games*, llevaba el menú y otros diez, y para jugar a estos tres pedía volver a meter el de Nyanpi.

Sin el disco 2 también se puede llegar: son programas en BASIC, y se arrancan con `RUN"OPEN.BAS"`, `RUN"SM.BAS"` y `RUN"DARUMA.BAS"`. Hay que estar en el BASIC antes de meter el disco, porque si no arranca Nyanpi. Nosotros los hemos abierto desde el [menú provisional](SECRETOS.html), que hace ese mismo RUN.

Están escritos en BASIC con un pedazo en código máquina. La música de los dos primeros pide un FM (MSX-MUSIC); sin él, *Sum the Forever* solo tiene ruidos y *Summarine 707* toca una versión más pobre con el sonido de siempre.

## Sum the Forever

サム・ザ・フォエバー, «Sum, para siempre»: el último de la serie, y cada escenario es uno de los juegos anteriores.

| | |
|---|---|
| ![el título](../imagenes/forever_titulo.gif) | ![elegir el orden](../imagenes/forever_elige.png) |

La presentación cuenta quién es el héroe:

![el rótulo de la presentación](../imagenes/forever_rotulo.png)

*Año 1 de Heisei (1989). Había un aventurero. Osamu Harada, veinticuatro años. La gente lo llamaba «Sum».*

*El rótulo está dibujado desde su fichero del disco, `MOJI.M5`, con colores nuestros. El nombre va en kanji; leemos «Osamu» porque uno de los escenarios se llama «Osamuchan».*

Primero se decide **en qué orden se juegan los seis**. SHIFT o el segundo botón deshace la última elección, y si aún no has elegido ninguno, los pone en su orden.

| | |
|---|---|
| ![Sum's Adventure](../imagenes/forever_1.gif) | ![Test Driver](../imagenes/forever_2.gif) |
| ![Battle Worker](../imagenes/forever_3.gif) | ![Masked Rider Sum](../imagenes/forever_4.gif) |
| ![Osamuchan Siohigari](../imagenes/forever_5.gif) | ![Summarine 707](../imagenes/forever_6.gif) |

*Para enseñarlos todos hemos escrito en la memoria el orden y las vidas.*

- Se vuela con los cursores y se dispara con la barra. Solo puede haber dos disparos a la vez.
- **Cada escenario dura unos 47 segundos.** La figurita de arriba a la izquierda va de la S a la G: cuando llega, se acabó.
- Cada enemigo vale 1.000 puntos. En el primero hay 3 a la vez y en el sexto, 10: el número depende de por cuál vayas, no del escenario. Lo deprisa que van sí es de cada escenario, y donde más lentos van es en **Sum's Adventure: conviene dejarlo para el final**.
- Hay cinco vidas para todo. Al perder la última pone GAME OVER y CONTINUE なし, «no hay continuación».

| | |
|---|---|
| ![game over](../imagenes/forever_game_over.png) | ![el final](../imagenes/forever_final.gif) |

*El final va al doble de velocidad. Se ha llegado con el [truco](SECRETOS.html).* Dice: «Gracias por habernos animado tanto tiempo. Hasta que nos volvamos a ver. Adiós». El programa toca una melodía que en el listado se llama ホタルノヒカリ, *Hotaru no hikari*: es la que en Japón suena al cerrar las tiendas, con la música de *Auld Lang Syne*.

## Summarine 707

サムマリン707, «Submarino Sum 707».

| | |
|---|---|
| ![la portada](../imagenes/submarino_portada.png) | ![las instrucciones](../imagenes/submarino_reglas.png) |
| ![una partida](../imagenes/submarino_partida.gif) | ![sin aire](../imagenes/submarino_ahogado.gif) |

*Para la segunda hemos escrito en la memoria que queda un punto de aire.*

Vas en el submarino y hay que hundir el destructor de Takeshi, que pasa por arriba tirando cargas.

- **El torpedo se maneja con la barra**: mientras la aprietas va recto hacia delante, y al soltarla sube.
- Arriba a la derecha está el aire. Dura unos 34 segundos y se llena al subir a la superficie.
- El fondo del mar corre hacia la izquierda y te arrastra. Si te aplasta contra el borde, se acabó.
- **Cada cuatro hundidos se pone más difícil**: aguantan 2, 4 y 6 torpedos, tiran más cargas y el fondo corre más. A partir de 24 hundidos ya no empeora.

Hay dos finales:

| Con 30 hundidos o más | Con menos |
|---|---|
| ![capitán](../imagenes/submarino_capitan.png) | ![degradado](../imagenes/submarino_degradado.png) |
| «Has llegado a capitán» | «Te han degradado a aprendiz» |

*Hemos escrito en la memoria cuántos llevábamos.*

## Last Darumadedon

El título parece una broma con *Last Armageddon* y los *daruma*, los muñecos redondos japoneses. En la portada también pone サムのダルマおとし, «el *daruma otoshi* de Sum», que es el juego de tirar los discos de una pila a martillazos.

| | |
|---|---|
| ![la portada](../imagenes/daruma_portada.png) | ![una partida](../imagenes/daruma_partida.gif) |
| ![las instrucciones](../imagenes/daruma_reglas.png) | ![quién empieza](../imagenes/daruma_turno.png) |

Hay ocho pilas de uno a ocho discos. Por turnos, cada uno quita los que quiera **de una sola pila**. **Gana quien se lleva el último.** Es el *nim*, un juego con solución conocida:

1. Parte cada pila en trozos de 8, 4, 2 y 1. Una de 6 es 4 + 2; una de 5, 4 + 1.
2. Cuenta los trozos de cada tamaño. Si de alguno hay un número impar, puedes ganar.
3. Quita discos de una pila hasta que **de cada tamaño haya un número par**. Haz lo mismo en cada turno.

Sum no sabe este truco. Una de cada diez veces quita un disco de cualquier sitio; las demás, empareja las pilas iguales y actúa sobre las que no tienen pareja. Las instrucciones ya lo avisan: «Sum es un poco tonto, le ganarás enseguida».
