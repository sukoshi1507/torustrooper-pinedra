# Torus Trooper for MiSTer (Pinedra)

[Torus Trooper](https://github.com/M-HT/torus_trooper), the speeding tunnel shooter by Kenta Cho (ABA Games, 2004), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC.*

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

On one MiSTer at 640 x 480, an automatic game of about 14 seconds ran at 62 frames a second, and at 42 to 50 in its busiest moments; the game keeps its pace when it skips pictures. The pad, the pause, the saved scores and the replay were checked with the PC build. Physical controls, sound and later levels still need a playtest.

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused or finished game.
- Scores are saved at each game over, first thing on leaving, and never half written.
- The last replay is also kept when the game-over screen is left to time out.
- Barrages and music are taken in the order of their names, not the disk's.
- Less work for the same picture: the tunnel's sines are worked out once per ring instead of once per point, and the tunnel, sparks, ships and shots are drawn in a few large pieces instead of thousands of small ones.
- A damaged score file gives the starting values instead of being used.
- A shorter sound buffer.

`bulletml_d.cpp` is new: the C functions through which the game, in D, uses the C++ library libBulletML.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
Torus Trooper is by Kenta Cho, the version for D 2 and SDL2 by M-HT, libBulletML by shinichiro.h. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-Torus-Trooper.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.
