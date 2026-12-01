# CLAUDE.md

Guidance for Claude Code and other AI coding agents working in this repository.

**Read [AGENTS.md](AGENTS.md) first** — it is the full programming guide for the TE20 firmware
(hardware layer, Modbus tick hook, non-blocking EEPROM and sensor reads, the thermostat rules, the
build, and the mistakes that bite on this board).

Quick orientation:

| | |
|---|---|
| Board | GEVA **TE20** — fan-coil room thermostat, LED matrix, 3 touch keys, RS485 / Modbus RTU |
| MCU | ATmega328PB, `F_CPU` = **8 MHz** (16 MHz crystal, `CLKPR` = /2) |
| Build | MPLAB X v6.30+ **or** MPLAB extensions for VS Code, with **XC8 v3.10** (installed separately) |
| Production firmware | [`TE20-Modbus/`](TE20-Modbus/) |
| Bench-test firmware | [`TE20-Test/`](TE20-Test/) |
| Shared code | [`Library/`](Library/) — must stay a sibling of the project folders (`../Library`) |
| Register map | [docs/modbus-register-map.md](docs/modbus-register-map.md) |
| Thermostat behaviour | [docs/thermostat.md](docs/thermostat.md) |
| Configuration / EEPROM / customising | [docs/configuration.md](docs/configuration.md) |
| Upload (bootloader over RS485) | [docs/firmware-upload.md](docs/firmware-upload.md) |

Hard constraints:

- The application must stay **below 0x3E00** (15 872 bytes — bootloader). V3 uses **15 723 bytes**
  (text + data) with the free XC8 at `-O2`: **149 bytes free**. Check after every build.
- In `TE20-Modbus`: `timer1ms_callback = PetitModBus_TimerValues;`, wait with `delay_modbus()`,
  read the sensor with `ReadTempStart()`/`ReadTempEnd()`, save settings only through `eePump()`.
- Room mode is not saved and is *Occupied* at power-up; keys work only in *Occupied*.
- Source comments are Italian, documentation is English.
- Never commit `build/`, `dist/`, `out/`, `_build/`, `cmake/`, `.generated_files/` or
  `nbproject/Makefile-local-default.mk`.
