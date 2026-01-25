## About
agnes is a NES emulation library written in C with an easy to use API, by [Krzysztof Gabis](https://github.com/kgabis). It consists of only 2 files (`agnes.h` and `agnes.c`).

## Features
* Only 2 files (`agnes.h` and `agnes.c`).
* Easy to use.
* MIT licensed.
* Supports NROM, UxROM, MMC1 and MMC3 mappers.

## API example
```c
agnes_t *agnes = agnes_make();
agnes_load_ines_data(agnes, game_data, game_data_size);
while (true) {
    agnes_input_t input;
    get_input(&input);

    agnes_set_input(agnes, &input, NULL);

    agnes_next_frame(agnes);

    for (int y = 0; y < AGNES_SCREEN_HEIGHT; y++) {
        for (int x = 0; x < AGNES_SCREEN_WIDTH; x++) {
            agnes_color_t c = agnes_get_screen_pixel(agnes, x, y);
            display_pixel(x, y, c);
        }
    }
}
agnes_destroy(agnes);
```

Full and working examples can be found in [examples directory](http://github.com/kgabis/agnes/tree/master/examples).

## Screenshots
<p float="left">
    <img src="https://github.com/kgabis/agnes/blob/master/screens/smb.png" alt="Super Mario Bros" width="256"/>
    <img src="https://github.com/kgabis/agnes/blob/master/screens/smb3.png" alt="Super Mario Bros 3" width="256"/>
    <img src="https://github.com/kgabis/agnes/blob/master/screens/kirby.png" alt="Kirby's Adventure" width="256"/>
    <img src="https://github.com/kgabis/agnes/blob/master/screens/radracer2.png" alt="Rad Racer II" width="256"/>
    <img src="https://github.com/kgabis/agnes/blob/master/screens/contra.png" alt="Contra" width="256"/>
    <img src="https://github.com/kgabis/agnes/blob/master/screens/dk.png" alt="Donkey Kong" width="256"/>
</p>

## Installation

Run:

```bash
$ npm i agnes.c
```

And then include `agnes.h` as follows:

```c
// main.c
#include <agnes.h>

int main() { /* ... */ }
```

Finally, compile while adding the path `node_modules/agnes.c` to your compiler's include paths.

```bash
$ clang -I./node_modules/agnes.c main.c  # or, use gcc
$ gcc   -I./node_modules/agnes.c main.c
```

You may also use a simpler approach with the [cpoach](https://www.npmjs.com/package/cpoach.sh) tool, which automatically adds the necessary include paths of all the installed dependencies for your project.

```bash
$ cpoach clang main.c  # or, use gcc
$ cpoach gcc   main.c
```

## Testing
Run ```cd node_modules/agnes.c/tests && run_tests.sh ROM_DIRECTORY``` to compile and run tests.

Since I cannot add roms to this project they must be downloaded manually. Please look at contents of [examples/recs.tar.gz](http://github.com/kgabis/agnes/tree/master/examples/recs.tar.gz) for names of roms that are required to run tests. Emulator testing roms (such as nestest.nes or official_only.nes) can be obtained from [here](https://wiki.nesdev.com/w/index.php/Emulator_tests). If you want to update add a recording or update an existing one run ```recorder``` (located in tests dir).

## TODO
* APU emulation.
* Optimizations.
* More mappers.
* Being able to access CPU and PPU state using API.

## Splitting and joining
agnes.c can be split into separate files by running ```utils/split.py```:
```bash
utils/split.py --input agnes.c --output-path src
```

It can be joined back into a single file with ```utils/join.py```:
```bash
utils/join.py --template utils/agnes.c.templ --path src --output agnes.c
```

## Contributing
I will always merge *working* bug fixes. However, if you want to add something new to the API, please create an "issue" on github for this first so we can discuss if it should end up in the library before you start implementing it.

## Acknowledgements
*[NesDev Wiki](http://wiki.nesdev.com/w/index.php/Nesdev_Wiki)*

Other open-source NES emulators, that were extremely helpful as a reference:
* https://github.com/fogleman/nes
* https://github.com/AndreaOrru/LaiNES
* https://github.com/ulfalizer/nesalizer/blob/master/src/ppu.cpp
* https://github.com/daniel5151/ANESE

Also, many thanks to [Mateusz Belicki](https://github.com/mbelicki/) for all his suggestions and help.

## License
[The MIT License (MIT)](http://opensource.org/licenses/mit-license.php)

<br>
<br>


[![](https://raw.githubusercontent.com/qb40/designs/gh-pages/0/image/11.png)](https://wolfram77.github.io)<br>
[![SRC](https://img.shields.io/badge/src-repo-green?logo=Org)](https://github.com/kgabis/agnes)
[![ORG](https://img.shields.io/badge/org-nodef-green?logo=Org)](https://nodef.github.io)
![](https://ga-beacon.deno.dev/G-RC63DPBH3P:SH3Eq-NoQ9mwgYeHWxu7cw/github.com/nodef/agnes.c)
