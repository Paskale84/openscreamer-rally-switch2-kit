# OpenScreamer Rally for Nintendo Switch 2

Patch and scripts to build *Screamer Rally* as Switch 2 homebrew for kaiHEN, from
[Zer0one's fork](https://github.com/Zer0one/openscreamer) of
[OpenScreamer](https://github.com/ItsDanik/openscreamer).
The game is drawn as its 3Dfx version, by the GPU through Vulkan.

Version 0.3.0, tested on real hardware: a steady 60 frames a second in races.

- 3D drawn at 1280x960 and put together on the GPU, up to 60 frames a second
- Right stick: down looks behind, left and right to the sides
- Controller vibration with sides: a knock on the right is felt in the right Joy-Con

This repository contains no games, game data or binaries: you need the files from your own original copy.

## Building (Linux or WSL, with git and Docker)

    bash build.sh

If Docker requires root: `sudo bash build.sh`. The result is `out/openscreamer-rally.nro`.

## SD card

The program goes in `/switch/openscreamer-rally/openscreamer-rally.nro`. Beside it, one of these:

- **the image of your disc**, the `.cue` with its `.bin` files (or a `.chd`): nothing else is needed, music included;
- **a folder** `screamerrally` with the disc's `DATA` and `GFX`, and optionally `music`
  (`track_02.ogg`, `track_03.ogg` ... or `.mp3` / `.wav`).

If the game is not found the program says so on the screen, and `openscreamer.log` lists what is in the folder.

## Controls

| Button | In a race | In the menus |
|--------|-----------|--------------|
| A / ZR | accelerate | A: choose |
| B / ZL | brake | B: back |
| Left stick, D-pad | steer | move |
| R / L | gear up / down | |
| Y | change view | |
| X | mirror | |
| Right stick | down: look behind; left, right: to the sides | |
| + | pause | choose |

## Logs and switches

`openscreamer.log` and `vulkan.log` are written to `/switch/openscreamer-rally/`.
A file with one of these names (empty, except `rumble.txt`) in the same folder changes how the program runs:

| File | Effect |
|------|--------|
| `software.txt` | the game's own drawing, 640x400 in 65K colours |
| `256.txt` | the same in 256 colours |
| `cpu.txt` | 3Dfx drawn by the CPU instead of the GPU |
| `lores.txt` | the 3D at 640x480, the size of the original program |
| `50fps.txt` | 50 frames a second, the speed of the original, instead of 60 |
| `pixel.txt` | sharp pixels instead of a smoothed picture |
| `novibra.txt` | no controller vibration |
| `rumble.txt` | vibration strength in percent: the file holds one number (`100` is normal, `0` is off) |

## Known limits

- Texts, instruments, menus' 2D art and the mirror are at the original 640x480.
- The right stick works in the two views from behind the car.
- Only one player has been tried; no network play.

## Warning

Using a modified console can get you banned online, and homebrew can damage it.
Use at your own risk, with no warranty. Not affiliated with Nintendo or the game rights holders.
The icon was generated with AI. All names and marks belong to their owners.

## Thanks

- [Zer0one](https://github.com/Zer0one/openscreamer): Screamer Rally, the 3Dfx editions and their Vulkan drawing, which this is built on
- [ItsDanik](https://github.com/ItsDanik/openscreamer): OpenScreamer, where it all comes from
- [ouncebrew](https://github.com/ouncebrew): kaiHEN, libounce, ounce-devkit, OunceVK
- [devkitPro](https://devkitpro.org) and [switchbrew](https://github.com/switchbrew/libnx): devkitA64 and libnx
- [SDL](https://libsdl.org) and [Mesa](https://mesa3d.org)
- [Khronos](https://www.khronos.org/vulkan/) (Vulkan) and [Google](https://github.com/google/swiftshader) (SwiftShader, used for testing)
- **Claude** (Anthropic): wrote the Switch 2 adaptation and the scripts;
  building and console testing are done by the repository author

## License

GPL-3.0 (see `LICENSE`), same as OpenScreamer.
