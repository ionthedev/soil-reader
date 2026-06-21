# PlatformIO Embedded Template

This template is a `devenv`-first PlatformIO workspace for ESP32 and STM32
projects. PlatformIO owns board packages, frameworks, builds, uploads, tests,
and debug sessions. The Nix shell owns repeatable host tooling.

## Layout

- `devenv.nix`: reproducible PlatformIO, OpenOCD, ST-Link, ESPTool, clangd, and debugger tooling.
- `platformio.ini`: board environments and shared build/check settings.
- `src/`: firmware source.
- `include/`: project headers.
- `lib/`: private libraries.
- `test/`: PlatformIO Unity tests.
- `scripts/refresh-compiledb`: generates `compile_commands.json` for clangd.

## Daily Commands

Run these inside the devenv shell, or from Neovim's project command picker.

```sh
pio-build
pio-upload
pio-monitor
pio-debug
pio-debug-gdb
pio-check
pio-test
pio-compiledb
```

The active board is selected by `PIOENV`, which defaults to `esp32dev`.

```sh
PIOENV=nucleo_f401re pio-build
PIOENV=nucleo_f401re pio-upload
PIOENV=nucleo_f401re pio-debug
PIOENV=esp32dev pio-monitor
```

## Debugging

Use `pio-debug` for the normal interactive PlatformIO debugger, or
`pio-debug-gdb` when you want PlatformIO to launch the GDB interface directly.
Neovim's project command picker exposes both commands per PlatformIO
environment.

The STM32 Nucleo environment is ready for ST-Link debug. The ESP32 environment
builds and flashes over serial by default; for source-level debug, connect an
ESP-Prog or other supported JTAG probe and uncomment the `debug_tool` and
`upload_protocol` lines in `platformio.ini`.

## Board Changes

Change `platformio.ini` when switching boards. The two starter environments are:

- `esp32dev`: ESP32 DevKit-style Arduino project.
- `nucleo_f401re`: STM32 Nucleo F401RE Arduino project using ST-Link upload/debug.

For HAL-first STM32 work, copy the commented `nucleo_f401re_cube` section and
adapt it to the target board.
