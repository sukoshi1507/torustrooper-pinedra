# Torus Trooper for MiSTer (Pinedra)

[Torus Trooper](https://github.com/M-HT/torus_trooper), the speeding tunnel shooter by Kenta Cho (ABA Games, 2004), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

> **A fan port.** It is made with respect for the independent spirit of the game and the work of its author. Its aim is to help more people discover titles that are usually known only to players in Japan.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC. [En français plus bas.](#en-français)*

It is not part of Pinedra Collection and not made by ABA Games: please report problems with it [here](https://github.com/sukoshi1507/torustrooper-pinedra/issues).

## Installing

You need a MiSTer with Pinedra Collection installed and set up (`pinedra_setup` run once).

**With update_all** (keeps it up to date):

1. Download [`downloader_torustrooper_pinedra.ini`](https://github.com/sukoshi1507/torustrooper-pinedra/releases/latest/download/downloader_torustrooper_pinedra.ini) into the SD card's top folder, next to `downloader.ini`.
2. Run `update_all`.
3. In MiSTer's menu: **Pinedra Collection**, then **Torus Trooper**.

**By hand:** unpack the zip of the [latest release](https://github.com/sukoshi1507/torustrooper-pinedra/releases/latest) into the SD card's top folder.

Pinedra Collection's own page of games does not show Torus Trooper: start it from MiSTer's menu.

## Playing

Fly down the tunnel, shoot, and keep the clock from running out. Being hit costs 15 seconds; points and bosses give time back.

| | Pad | Keyboard |
|---|---|---|
| Steer, choose the grade and level | D-pad or left stick | Arrows |
| Speed up | Up | Up |
| Shoot (hold), start | A, Y | Z |
| Charge shot (hold, let go); in the title, watch the last game | B, X | X |
| Pause | Start | P |
| Back to the title | Select, while paused or when the game is over | Esc |
| Quit | MiSTer's menu | Esc in the title |

A charge shot goes through enemies, wipes out bullets, raises the multiplier and brakes the ship.

The scores (`tt.prf`) and the last game's replay are kept in `games/pinedra/torustrooper`, on the drive Pinedra Collection uses for its games.

## Tested

On one MiSTer at 640 x 480, with the processor at 1000 MHz, 14 seconds of a recorded game played back at 56 to 62 frames a second, and at 44 to 48 in the busiest part; the game keeps its pace when it skips pictures. The pad, the pause, the saved scores, the replay and damaged files were checked with the PC build. It was then played on the same MiSTer with a gamepad: controls, sound, smoothness and saved scores were fine.

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused or finished game.
- Scores are saved at each game over, first thing on leaving, and never half written.
- The last replay is kept whichever way the game-over screen is left.
- Barrages and music are taken in the order of their names, not the disk's.
- The renderer batches the tunnel panels, edges and sparks. During play it also simplifies distant wing outlines, sparks, ordinary player shots and the wire grid on closed sections of the tunnel. Replays use full detail. Set `TT_FULL_DETAIL=1` in the launch environment for full detail during play too. Collision shapes and enemy bullet patterns are unchanged.
- A damaged score file gives the starting values, and a damaged replay is left out.
- A shorter sound buffer.

`bulletml_d.cpp` is new: the C functions through which the game, in D, uses the C++ library libBulletML.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
Torus Trooper is by Kenta Cho, the version for D 2 and SDL2 by M-HT, libBulletML by shinichiro.h. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-Torus-Trooper.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.

## En français

> **Portage de fan.** Cette adaptation non officielle respecte le caractère indépendant du jeu et le travail de son auteur. Son but est de faire découvrir des titres habituellement connus du seul public japonais.

Portage non officiel de Torus Trooper sur MiSTer. Il faut Pinedra Collection déjà installé. Le jeu est gratuit et fourni.

1. Mets [`downloader_torustrooper_pinedra.ini`](https://github.com/sukoshi1507/torustrooper-pinedra/releases/latest/download/downloader_torustrooper_pinedra.ini) à la racine de la carte SD, à côté de `downloader.ini`.
2. Lance `update_all`.
3. Dans le menu du MiSTer : **Pinedra Collection**, puis **Torus Trooper**.

Sans `update_all`, décompresse le zip de la dernière version à la racine de la carte SD.

Haut accélère, A ou Y tire, B ou X charge un tir puissant, Start met en pause, Select pendant la pause revient au titre.
