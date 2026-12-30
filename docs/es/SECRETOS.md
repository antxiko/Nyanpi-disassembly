# Secretos

## CTRL + S + U + M

En *Sum the Forever*, apretando **a la vez CTRL, S, U y M** el escenario se da por acabado. Está comprobado en los seis: así hemos llegado al final. Lo mira `mira_trampa` (`0x9E3F` de `src/forever.asm`).

## El menú provisional

En el sector 1376 hay un menú entero que en este disco no carga nadie:

![el menú provisional](../imagenes/serie_menu.png)

*Lo hemos cargado nosotros a mano.*

Pone «SumGames 総集編 仮メニュー»: «Sum Games, la recopilación. **Menú provisional**». El de verdad va en el disco 2. Este tiene los trece juegos, y los tres del disco 1 arrancan desde él. Lleva un fallo: cada juego tiene un color para la marca, pero la lista solo tiene nueve. Con los cuatro últimos lee el programa que viene detrás y salen colores al azar.

| | | |
|---|---|---|
| マウスゲームス, juegos de ratón | ムーンランディング, alunizaje | サムの冒険, la aventura de Sum |
| テストドライバーサム, Sum piloto de pruebas | バトルワーカーサム, Sum obrero de combate | 小戦略, pequeña estrategia |
| おさむちゃん潮干狩, Osamu-chan coge almejas | 仮面ハラダーサム, Sum el enmascarado | ミサイル人間サム, Sum el hombre misil |
| サム64, Sum 64 | サムマリン707 | ラストダルマゲドン |
| サム・ザ・フォーエバー | | |

## Un trozo del manual, en sectores libres

En los sectores 244 a 261, que para el disco están vacíos, quedan 9 KB de texto en japonés: **las instrucciones de los juegos de Sum**. No lo lee ningún programa. Explica cómo se juega a cada uno y en qué número de *Disc Station* salió:

| Juego | Número |
|---|---|
| Test Driver Sum | 2 |
| Battle Worker Sum, y la pequeña estrategia | 3 |
| Osamu-chan coge almejas, y Sum el enmascarado | 4 |
| Sum el hombre misil, y Sum 64 | 5 |
| **Summarine 707** y **Last Darumadedon** | 6 |
| **Sum the Forever** | 8 |

De los tres de este disco dice, por ejemplo: «Al elegir Summarine 707 sale el mensaje "ponga el disco 1"; cambie el disco de la unidad A por el disco 1, *Nyanpi*, y pulse la barra. (...) Este juego no suena si no hay un FM». Y para Sum el enmascarado hay que transformarse con la combinación «arriba, arriba, abajo, abajo, izquierda, derecha, izquierda, derecha, B, A».

## La ronda 41

El fichero de rondas del usuario no viene vacío. Las nueve primeras son copias de rondas del juego (la 1, la 3, la 7, la 19, la 4, la 31, la 30, la 20 y la 28). **La décima no está en el juego**:

![la ronda que sobra](../imagenes/ronda_U10.png)

Está a medio hacer: no tiene ni cubo ni sitio para el gato, y saliendo de arriba a la izquierda no se pueden coger todos los ovillos (el buscador ha probado las 2.576 posiciones a las que se llega). Con USER DATA se puede entrar en ella.

## El menú de los programadores

Dentro del sistema del disco hay otro menú, con su propia música:

![el menú de desarrollo](../imagenes/dmsys_menu.png)

*También a mano: ningún camino del juego lleva a él.*

«DISC STATION, disco de desarrollo». Con los cursores se elige un número del 1 al 44 y arranca ese trozo del disco.

## Dibujos de prueba

En la hoja de los dibujos hay cosas que no se usan:

![borradores](../imagenes/borradores.png)

Tres pruebas del ovillo, y dos caras del gato en grande. La última está entre las casillas del juego, pero no sale en ninguna ronda ni en ningún menú.
