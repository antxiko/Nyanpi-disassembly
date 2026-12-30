# Under the hood

## The disk

It is 720 KB with two things mixed together:

| Sectors | What is there |
|---|---|
| 0 | the boot sector: loads the system from sector 1408 on |
| 1 to 13 | the file list |
| 14 to 435 | the files of the three Sum games, and NYAN.DAT with the user's rounds |
| 640 to 703 | Nyanpi: the game and its drawings |
| 704 to 725 | the title, the menus and the editor |
| 736 to 797 | the 40 rounds: 768 bytes each, 24 rows of 32 squares |
| 800 to 855 | the cat selection screen and the other cats |
| 1376 to 1398 | the provisional menu |
| 1408 to 1435 | DMSYS, Compile's system, with its sound engine |
| 1439 | the round you have reached |

Nyanpi doesn't use the files: it asks for sectors. That is how both fit on one disk.

## The dumps

There are five dumps of the original disk and three English translations. **They all carry the same program, sector by sector**, including the ones labelled as issue 3 of *Disc Station Deluxe*. The one collections call "Nyanpi (1989)" is that very disk: there are not two versions, and no extra levels.

Only three things change, and the game itself writes all three when you use it:

| Dump | NYAN.DAT, its date | User's rounds | Saved round |
|---|---|---|---|
| **the one used here** | **12 October 1990** | nine from the game and one more | 3 |
| the other "1989" one | 2 June 1991 | one somebody made | 17 |
| Disc Station Deluxe | 23 June 1991 | two somebody made | 3 |
| Disc Station Deluxe, disk 1 of 2 | 13 September 1991 | two somebody made | 21 |
| Disc Station Deluxe, alternate | 13 June 2049 (a clock set wrong) | empty | 40 |

We used the first because nobody has saved to it: its rounds are dated when the disk was made.

**The year.** Nyanpi doesn't show it. The files on the disk run from July 1989 to October 1990, which is why we say 1990. Two of the Sum games do show it: ©1989 SUM SOFT.

The translations change 36 sectors: the title, the cat selection screen and a few labels.

## The pieces

| Listing | Where it runs | Bytes | What it is |
|---|---|---|---|
| `src/arranque.asm` | `0xC000` | 512 | the boot sector |
| `src/juego.asm` | `0x4000` | 16,384 | Nyanpi: the game |
| `src/menu.asm` | `0x8000` | 11,264 | Nyanpi: the title, the menus and the editor |
| `src/serie.asm` | `0x4000` | 11,776 | the provisional menu of the Sum series |
| `src/dmsys.asm` | `0x0100` | 4,017 | DMSYS, the system |
| `src/residente.asm` | `0xC000` | 634 | what DMSYS always keeps in memory |
| `src/psg.asm` | `0x132B` | 27 | DMSYS: silencing the PSG |
| `src/gancho.asm` | `0xC700` | 13 | DMSYS: the music hook |
| `src/sonido.asm` | `0x1353` | 9,645 | DMSYS: the sound engine |
| `src/forever.asm` | `0x9800` | 3,422 | Sum the Forever |
| `src/submarino.asm` | `0xA000` | 11,582 | Summarine 707 |
| `src/sum_carga.asm` | `0xB000` | 5,000 | Sum the Forever: sets up the music |
| `src/sum_puente.asm` | `0xDD00` | 251 | the bridge to its engine |
| `src/sum_motor.asm` | `0x4000` | 3,958 | its music engine |
| `src/sub_carga.asm` | `0xC000` | 66 | Summarine 707: sets up the music |
| `src/sub_puente.asm` | `0xDD00` | 75 | the bridge to its engine |
| `src/sub_motor.asm` | `0x4000` | 6,044 | its engine and its score |


## The listings in numbers

| | |
|---|---|
| Bytes in the listings | 84,670 |
| Code | 34,455 |
| Named data | 50,215 |
| Instructions | 17,730 |
| Commented | 8,207 (46.3%) |
| ... written by hand | 1,438 |
| ... copied from other Compile disks, where the code is the same | 2,472 |
| ... automatic, from the names | 4,297 |

## How it works

The main routines of `src/juego.asm`:

| Routine | What it does |
|---|---|
| `parte` (0x40BF) | jumps to whichever part of the game is due |
| `bucle` (0x4172) | one frame of play |
| `interrupcion` (0x4293) | sprites, colours and music |
| `gato` (0x4322) | the cat |
| `gato_sube` (0x43B6) | the jump |
| `choca` (0x48B9) | what is in front of it and below |
| `torno` (0x4991) | a turnstile being pushed |
| `brazo` (0x4B76) | an arm turning |
| `pinta_ronda` (0x556D) | draws the map and counts the balls |
| `guarda_ronda` (0x5220) | writes how far you have got to the disk |

- **The turnstiles** are tasks: pushing one creates a task per arm, and each wipes its arm off the map, draws it in three positions and writes it back in its new place.
- **DMSYS** is the system Compile used on its disks. Its header says v2.2 and its menu, v2.51.
- **The music engine of *Sum the Forever*** keeps the scores in video memory, because there is no room for them in the other.

## Bugs nobody notices

- On the way into the editor the game means to jump to `0x8003` and jumps to `0x8002`. It lands on the last byte of the previous instruction, which happens to be a harmless addition, and carries on fine.
- The provisional menu, loaded with this disk's system, hangs: it expects the memory to be set up another way.

## The checks

- All 17 listings reassemble to their bytes, the five BASIC programs are rebuilt from the text, and with all that **the disk comes out identical, byte for byte**.
- Every one of its 737,280 bytes has been accounted for.
- The 41 rounds drawn here match, dot for dot, what the game leaves in video memory.
- All 40 solutions were played in full on the emulator, with the keys, until the game declared the round finished.
