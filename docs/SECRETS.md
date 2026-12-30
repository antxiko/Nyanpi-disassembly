# Secrets

## CTRL + S + U + M

In *Sum the Forever*, holding **CTRL, S, U and M all at once** finishes the stage. We checked it on all six: that is how we got to the ending. `mira_trampa` looks for it (`0x9E3F` of `src/forever.asm`).

## The provisional menu

At sector 1376 there is a whole menu that nothing on this disk loads:

![the provisional menu](imagenes/serie_menu.png)

*We loaded it by hand.*

It says "SumGames 総集編 仮メニュー": "Sum Games, the collection. **Provisional menu**". The real one is on disk 2. This one has all thirteen games, and the three on disk 1 do start from it. It has a bug: each game has its own colour for the cursor, but the list only has nine. For the last four it reads the program that comes next, and random colours come out.

| | | |
|---|---|---|
| マウスゲームス, mouse games | ムーンランディング, moon landing | サムの冒険, Sum's adventure |
| テストドライバーサム, test driver Sum | バトルワーカーサム, battle worker Sum | 小戦略, little strategy |
| おさむちゃん潮干狩, Osamu-chan goes clam digging | 仮面ハラダーサム, masked rider Sum | ミサイル人間サム, missile man Sum |
| サム64, Sum 64 | サムマリン707 | ラストダルマゲドン |
| サム・ザ・フォーエバー | | |

## A piece of the manual, in free sectors

Sectors 244 to 261, which are empty as far as the disk is concerned, still hold 9 KB of Japanese text: **the instructions for the Sum games**. No program reads it. It explains how to play each one and which issue of *Disc Station* it came in:

| Game | Issue |
|---|---|
| Test driver Sum | 2 |
| Battle worker Sum, and the little strategy | 3 |
| Osamu-chan goes clam digging, and masked rider Sum | 4 |
| Missile man Sum, and Sum 64 | 5 |
| **Summarine 707** and **Last Darumadedon** | 6 |
| **Sum the Forever** | 8 |

About the ones on this disk it says, for instance: "When you choose Summarine 707 the message 'insert disk 1' appears; change the disk in drive A for disk 1, *Nyanpi*, and press the space bar. (...) This game makes no sound without an FM chip". And masked rider Sum transforms with "up, up, down, down, left, right, left, right, B, A".

## Round 41

The user's round file doesn't come empty. The first nine are copies of rounds from the game (1, 3, 7, 19, 4, 31, 30, 20 and 28). **The tenth is not in the game**:

![the spare round](imagenes/ronda_U10.png)

It is half made: it has no dustbin and no place for the cat, and starting from the top left you can't take every ball (the search tried all 2,576 positions you can reach). You can get into it with USER DATA.

## The programmers' menu

Inside the disk's system there is another menu, with its own music:

![the development menu](imagenes/dmsys_menu.png)

*By hand too: no path in the game leads to it.*

"DISC STATION, development disk". The cursor keys pick a number from 1 to 44 and that piece of the disk starts.

## Test drawings

The sheet of drawings has things that are never used:

![drafts](imagenes/borradores.png)

Three tries at the ball, and two large faces of the cat. The last one sits among the game's own squares, but it is not in any round or any menu.
