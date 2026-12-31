# The Sum games

There are three more games on the same disk, and you don't see them when it starts. They belong to the **Sum series**: short joke games that Compile put in its disk magazine, *Disc Station*, starring a character called サム, "Sum". Nyanpi was **disk 1 of issue 3 of *Disc Station Deluxe***; disk 2, *Sum Games*, had the menu and ten more, and to play these three it asked for the Nyanpi disk back.

You can also get there without disk 2: they are BASIC programs, started with `RUN"OPEN.BAS"`, `RUN"SM.BAS"` and `RUN"DARUMA.BAS"`. You have to be in BASIC before putting the disk in, or Nyanpi starts. We opened them from the [provisional menu](SECRETS.html), which does that same RUN.

They are written in BASIC with a piece of machine code. The music of the first two wants an FM chip (MSX-MUSIC); without one, *Sum the Forever* only has effects and *Summarine 707* plays a thinner version on the ordinary sound chip.

## Sum the Forever

サム・ザ・フォエバー: the last of the series, and every stage is one of the earlier games.

| | |
|---|---|
| ![the title](imagenes/forever_titulo.gif) | ![choosing the order](imagenes/forever_elige.png) |

The introduction tells who the hero is:

![the caption of the introduction](imagenes/forever_rotulo.png)

*The first year of Heisei (1989). There was an adventurer. Osamu Harada, twenty-four years old. People called him "Sum".*

*The caption is drawn from its file on the disk, `MOJI.M5`, in our own colours. The name is in kanji; we read it "Osamu" because one of the stages is called "Osamuchan".*

First you decide **in what order to play all six**. SHIFT or the second button undoes the last choice; if you haven't chosen any yet, it puts them in their own order.

| | |
|---|---|
| ![Sum's Adventure](imagenes/forever_1.gif) | ![Test Driver](imagenes/forever_2.gif) |
| ![Battle Worker](imagenes/forever_3.gif) | ![Masked Rider Sum](imagenes/forever_4.gif) |
| ![Osamuchan Siohigari](imagenes/forever_5.gif) | ![Summarine 707](imagenes/forever_6.gif) |

*To show them all we wrote the order and the lives into memory.*

- You fly with the cursor keys and fire with the space bar. There can only be two shots at once.
- **Each stage lasts about 47 seconds.** The little figure at the top left goes from S to G: when it gets there, it's over.
- Each enemy is worth 1,000 points. There are 3 at a time in the first stage and 10 in the sixth: the number depends on how far you have got, not on the stage. How fast they go does depend on the stage, and they are slowest in **Sum's Adventure: it is a good one to leave for last**.
- There are five lives for the lot. When you lose the last one it says GAME OVER and CONTINUE なし, "no continue".

| | |
|---|---|
| ![game over](imagenes/forever_game_over.png) | ![the ending](imagenes/forever_final.gif) |

*The ending runs at double speed. We got there with the [cheat](SECRETS.html).* It says: "Thank you for your support for so long. Until we meet again. Goodbye". The program then plays a tune the listing calls ホタルノヒカリ, *Hotaru no hikari*: the one Japanese shops play at closing time, to the music of *Auld Lang Syne*.

## Summarine 707

サムマリン707, "Sum submarine 707".

| | |
|---|---|
| ![the title](imagenes/submarino_portada.png) | ![the instructions](imagenes/submarino_reglas.png) |
| ![a game](imagenes/submarino_partida.gif) | ![out of air](imagenes/submarino_ahogado.gif) |

*For the last one we wrote into memory that there was one point of air left.*

You are in the submarine and have to sink Takeshi's destroyer, which passes overhead dropping charges.

- **You steer the torpedo with the space bar**: while you hold it, it runs straight ahead, and when you let go it climbs.
- The air is at the top right. It lasts about 34 seconds and fills up at the surface.
- The sea bed runs to the left and drags you along. If it crushes you against the edge, that's it.
- **Every four sinkings it gets harder**: they take 2, 4 and then 6 torpedoes, drop more charges and the sea bed runs faster. After 24 sinkings it gets no worse.

There are two endings:

| With 30 sinkings or more | With fewer |
|---|---|
| ![captain](imagenes/submarino_capitan.png) | ![demoted](imagenes/submarino_degradado.png) |
| "You have become a captain" | "You have been demoted to apprentice" |

*We wrote the number of sinkings into memory.*

## Last Darumadedon

The title looks like a joke on *Last Armageddon* and the *daruma*, the round Japanese dolls. The title screen also says サムのダルマおとし, "Sum's *daruma otoshi*", the game of knocking the discs out of a pile with a mallet.

| | |
|---|---|
| ![the title](imagenes/daruma_portada.png) | ![a game](imagenes/daruma_partida.gif) |
| ![the instructions](imagenes/daruma_reglas.png) | ![who goes first](imagenes/daruma_turno.png) |

There are eight piles of one to eight discs. In turn, each player takes as many as they like **from a single pile**. **Whoever takes the last one wins.** It is *nim*, a game with a known solution:

1. Split each pile into chunks of 8, 4, 2 and 1. A pile of 6 is 4 + 2; a pile of 5, 4 + 1.
2. Count the chunks of each size. If there is an odd number of any of them, you can win.
3. Take discs from one pile until **there is an even number of every size**. Do the same every turn.

Sum doesn't know this. One time in ten he takes a single disc from anywhere; the rest of the time he pairs off equal piles and plays on the ones left over. The instructions even warn you: "Sum isn't very bright, so you'll beat him in no time".
