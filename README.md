# CH32 Snake

Snake for the CH32V003 RISC-V microcontroller, written in bare-metal Zig without
a HAL.

![Snake running on an SSD1306 OLED display](docs/demo.gif)

## Features

- Clock, GPIO, I²C and USART are configured directly through registers
- Register definitions are typed with Zig packed structs
- Own startup code, interrupt vector table and linker script
- SSD1306 output with a framebuffer and I²C error recovery
- Input is handled in the USART receive interrupt

## Hardware

- CH32V003
- SSD1306 OLED, 128x64, I²C address `0x3C`
- USB-UART adapter for the controls

| Signal | Pin |
|---|---|
| Display SDA | PC1 |
| Display SCL | PC2 |
| USART TX | PD5 |
| USART RX | PD6 |

## Controls

Open a serial terminal at 115200 baud:

| Key | Action |
|---|---|
| `e` | Up |
| `d` | Down |
| `s` | Left |
| `f` | Right |
| `r` | Restart |

The snake wraps around the screen edges. Running into itself restarts the game.

## Build and flash

The Nix flake provides the Zig version the project was written for. Newer Zig
releases may not build it.

```sh
nix develop
zig build
```

Flash the result with [wlink](https://github.com/ch32-rs/wlink):

```sh
wlink flash zig-out/bin/hello-ch32v003.bin
```
