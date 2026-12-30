# The game

*Nyanpi* (にゃんぴ) is a puzzle game by Compile for the MSX2. You lead a cat around a fixed screen: you have to **take every yellow ball and reach the dustbin**. There are 40 rounds, one screen each.

![the title](imagenes/portada.png)

The game never says what the yellow balls are; we call them balls of wool because of the white thread hanging from them.

## Controls

| | Keyboard | Joystick |
|---|---|---|
| walk | left and right | the stick |
| jump | **Z** or the space bar and, while holding it, left or right | the second button and the stick |
| walk up to a turnstile **without pushing it** | hold **X** or SHIFT | the first button |
| start the round again | ESC | |
| back to the title | STOP | |

## The rules

The cat is two squares wide and two tall, and everything moves in squares of eight dots.

- **Walking.** A step is one square. With no floor below, it falls until there is one; you can't steer it while it falls.
- **Jumping won't get you across gaps.** It is for climbing: the cat goes straight up, against whatever is beside it, and as soon as it clears the top it moves in one square. It can climb three squares at most. If there is nothing beside it, it comes back down where it was.
- **The balls.** They are solid: the cat can't walk through them, and it can stand on them. To take one you must walk into its side **at exactly the same height**; one square higher or lower won't do.
- **The dustbin.** Once you have every ball, touching it ends the round. In rounds with no dustbin, taking the last ball ends it.
- **You can't die** and there is no clock. What you can do is get stuck, and that is what ESC is for.

| | |
|---|---|
| ![taking balls](imagenes/ovillos.gif) | ![climbing](imagenes/salto.gif) |

## The turnstiles

The grey bars that turn are turnstiles: a pivot with one to four arms, each two squares long. They are what makes the game hard.

![pushing turnstiles](imagenes/torno.gif)

*Round 10, from move 20 on. We got into the rounds on these pages by writing their number into memory.*

- You push them by **walking into an upright arm**. Arms lying flat are floor.
- Every push is **a quarter turn**, all the arms at once.
- Push the upper arm and it turns the way you are walking; push the lower one and it turns the other way.
- **The cat goes through with it**: it moves three squares in one go. It only stays put if it touches nothing but the tip of the arm: with its feet on the upper one or its head on the lower one.
- If the pivot is right in front of the cat, nothing happens: you have to be level with the arms.
- **If any arm has no room, nothing turns** and the cat doesn't move either. The room each arm needs is a two by three rectangle on the side it is going to: no walls, no balls, no other turnstile.
- The cat itself doesn't count: it is never in the way.

All of this was read in the program (`0x4991` to `0x504D` of `src/juego.asm`). With these rules we wrote a search program that gives the solution to every round, and all 40 work on the emulator.

## The eight cats

You choose a cat before starting (ねこを選んでね, "choose a cat"). Only the drawing changes.

| | |
|---|---|
| ![choosing a cat](imagenes/elige_gato.png) | ![the eight cats](imagenes/gatos.gif) |

Leave it alone for four seconds and it sits down and wags its tail.

![the cat, sitting](imagenes/sentado.gif)

## Picking up where you left off

The game writes the highest round you have reached to the disk. Next time you can start from that one or any before it. There are no passwords.

![choosing a round](imagenes/elige_ronda.png)

## The ending

After round 40 the names come up, each with its own cat.

![the credits](imagenes/nombres.gif)

*To get here we wrote round 41 into memory.*

| | |
|---|---|
| Director | PAC |
| Programmer | Ryu Ohmori |
| Graphic designer | PAC |
| Sound composer | MATS |
| Special thanks to | Wani Tawarayama, Hex Kamiya, Machami, Shino P |
| Producer | Moo Niitani |
| Presented by | Compile |
