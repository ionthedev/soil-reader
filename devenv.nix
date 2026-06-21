{ pkgs, lib, ... }:

{
  packages = with pkgs; [
    platformio-core
    python3
    git

    # Editor and static-analysis tooling.
    clang
    clang-tools
    lldb
    gdb

    # Common upload/debug transports for STM32 and ESP32 work.
    openocd
    dfu-util
    stlink
    esptool

    # Project workflow helpers.
    just
    watchexec
  ] ++ lib.optionals pkgs.stdenv.isLinux [
    usbutils
  ];

  env = {
    PROJECT_NAME = "platformio";
    PLATFORMIO_CORE_DIR = ".pio/core";
    PLATFORMIO_GLOBALLIB_DIR = ".pio/lib";
    PLATFORMIO_PACKAGES_DIR = ".pio/packages";
    PLATFORMIO_CACHE_DIR = ".pio/cache";
    PLATFORMIO_BUILD_CACHE_DIR = ".pio/build-cache";
    PLATFORMIO_SETTING_ENABLE_TELEMETRY = "No";
    PLATFORMIO_SETTING_CHECK_PLATFORMIO_INTERVAL = "0";
    PIOENV = "esp32dev";
  };

  enterShell = ''
    echo "platformio embedded shell"
    echo ""
    echo "Commands:"
    echo "  pio-build        build the default PlatformIO environment"
    echo "  pio-build-all    build every environment"
    echo "  pio-upload       flash the default environment"
    echo "  pio-monitor      open the serial monitor"
    echo "  pio-debug        start PlatformIO debug"
    echo "  pio-debug-gdb    start PlatformIO debug with the GDB interface"
    echo "  pio-check        run PlatformIO static checks"
    echo "  pio-test         run PlatformIO tests"
    echo "  pio-compiledb    refresh compile_commands.json for clangd"
  '';

  scripts.pio-build.exec = ''
    pio run -e "$PIOENV"
    scripts/refresh-compiledb
  '';

  scripts.pio-build-all.exec = ''
    pio run
    scripts/refresh-compiledb
  '';

  scripts.pio-upload.exec = ''
    pio run -e "$PIOENV" -t upload
  '';

  scripts.pio-monitor.exec = ''
    pio device monitor -e "$PIOENV"
  '';

  scripts.pio-debug.exec = ''
    pio debug -e "$PIOENV"
  '';

  scripts.pio-debug-gdb.exec = ''
    pio debug -e "$PIOENV" --interface=gdb
  '';

  scripts.pio-check.exec = ''
    pio check -e "$PIOENV"
  '';

  scripts.pio-test.exec = ''
    pio test -e "$PIOENV"
  '';

  scripts.pio-clean.exec = ''
    pio run -e "$PIOENV" -t clean
  '';

  scripts.pio-compiledb.exec = ''
    scripts/refresh-compiledb
  '';
}
