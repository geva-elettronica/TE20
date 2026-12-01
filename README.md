# GEVA TE20 — open firmware

![GEVA TE20](images/TE20.jpg)

**TE20** is a wall-mounted **fan-coil room thermostat** for hotel rooms, with a dot-matrix LED
display and three capacitive touch keys (up, down, fan). It regulates **on its own** — valve plus a
three-speed fan — and talks to the building supervisor over an **RS485 / Modbus RTU** bus, from
which it receives its settings and the room state (check-out, check-in, occupied).
It is designed and manufactured by **[GEVA Elettronica](https://www.gevaelettronica.it)** (Italy).

This repository contains the **complete, buildable firmware source** of the TE20, published as
**open firmware** so that integrators and customers can read it, change the behaviour and load
their own build onto the thermostat.

> Writing or modifying TE20 firmware with an AI coding assistant? Read **[AGENTS.md](AGENTS.md)** —
> the LLM / agent programming guide for this board.

---

## Highlights

- **ATmega328PB** (AVR 8-bit), 32 KB flash, 2 KB RAM, running at **8 MHz** (16 MHz crystal, `CLKPR` = /2).
- **16 × 8 LED dot-matrix display** (two ISSI IS31FL3730 drivers on I²C), brightness follows the
  room light.
- **Sensirion SHT4x** temperature / humidity sensor, **ambient light sensor** on the ADC.
- **3 capacitive touch keys** (Microchip QTouch / PTC): ▲, ▼ and fan.
- **Outputs**: fan speed **V1 / V2 / V3** and the **valve**; buzzer and vibration motor for feedback.
- **2 digital inputs** — `In1` is the **window contact** — plus a setup button.
- **Stand-alone thermostat**: heating or cooling, hysteresis, automatic fan speed, fan relays always
  switched through "all off" (never two windings at once).
- **Three room modes** set from the bus — **CheckOut**, **CheckIn**, **Occupied** — each with its own
  setpoint and maximum fan speed. Keys work only in *Occupied*; the mode is **Occupied at power-up**.
- **Modbus RTU slave** (PetitModbus): functions **03**, **06**, **16**; reads temperature, humidity,
  light, window, fan, valve; writes mode and settings.
- **Settings saved in EEPROM without slowing the bus**: one byte per main-loop pass, the write is
  started and never waited for.
- **Field configuration from the keys**: Modbus address and baud rate.
- **Firmware update over the RS485 bus** with a resident bootloader — no programmer needed.

---

## Repository contents

| Path | Description |
|------|-------------|
| [`TE20-Modbus/`](TE20-Modbus/) | **Main firmware**: stand-alone thermostat, Modbus RTU slave. This is the one shipped on the thermostat. |
| [`TE20-Test/`](TE20-Test/) | **Bench-test firmware**: no Modbus, exercises display, sensors, keys, outputs, buzzer and vibration. A minimal starting point for custom firmware. |
| [`Library/`](Library/) | Shared sources used by both projects (hardware layer, display driver, font, timer, PetitModbus stack). |
| [`docs/`](docs/) | [Modbus register map](docs/modbus-register-map.md), [thermostat behaviour](docs/thermostat.md), [configuration and customisation](docs/configuration.md), [firmware upload](docs/firmware-upload.md). |
| [`images/`](images/) | Product photos. |
| [`AGENTS.md`](AGENTS.md) | Programming guide for LLMs / AI coding agents (and for humans in a hurry). |
| [`llms.txt`](llms.txt) | LLM-friendly map of the repository ([llmstxt.org](https://llmstxt.org) convention). |

Both MPLAB projects reference the shared code as `../Library/...`, so **keep the folder layout as it
is** — `Library/` must stay a sibling of the project folders.

---

## The two firmwares

### `TE20-Modbus` — the thermostat

The TE20 regulates the room by itself and the supervisor only **sets** and **reads**:

| Room mode (register 10) | Setpoint | Max fan speed | Keys |
|---|---|---|---|
| **0 — CheckOut** | register 16 | register 17 | ignored |
| **1 — CheckIn** | register 18 | register 19 | ignored |
| **2 — Occupied** *(power-up default)* | register 20 ± guest offset | register 21 | ▲ ▼ move the setpoint, fan key picks AUTO / 1 / 2 / 3 |

- In CheckOut and CheckIn the fan runs **as set**: automatic speed, never above the maximum of that
  mode. A maximum of **0** switches the fan coil off in that mode.
- In Occupied the guest moves the setpoint in 0.5 °C steps within ± the range in register 24, and
  the fan key cycles **AUTO → 1 → … → max → AUTO**. The guest's choices reset when the mode changes.
- The **window contact** (`In1`) stops valve and fan while the window is open.
- The display shows the room temperature; the dots in the top-right corner show the running fan
  speed. A key press shows the setpoint (or the fan choice) for 3 seconds.
- Every setting (registers 16…27) is **stored in EEPROM**; the **mode is not**, so after a power cut
  the room comes back as *Occupied*.
- The bus reads **temperature, humidity, light, window and inputs, fan speed, valve, active
  setpoint and status**.

Details: **[docs/thermostat.md](docs/thermostat.md)** and
**[docs/modbus-register-map.md](docs/modbus-register-map.md)**.

### `TE20-Test` — bench test

No Modbus: at power-up it plays a tone and pulses the RS485 driver, then shows the temperature on the
display. The fan key changes page (temperature → light → test value), ▲/▼ change the test value, and
values 201, 202, 203 switch on V1, V2, V3 with the valve; `In1` / `In2` force them too. It is the
smallest complete example of the hardware layer and a good base for a custom firmware.

---

## Toolchain

| Tool | Version used | Notes |
|------|--------------|-------|
| **MPLAB X IDE** | v6.30 or newer | or the **MPLAB extensions for VS Code** |
| **MPLAB XC8** | v3.10 | AVR support; the **free** licence is enough |
| **ATmega_DFP** device pack | 3.6.299 | installed by MPLAB X / the VS Code extensions |
| **MPLAB Code Configurator (MCC)** | — | only needed to regenerate `mcc_generated_files/` |

The *MPLAB extensions for VS Code* **do not install the XC8 compiler**: install XC8 from Microchip's
site first and check that `xc8-cc --version` runs, then install the extensions (or MPLAB X).

---

## Customising and building

1. **Get the sources**: clone this repository (or download the ZIP) and keep the layout as it is.
2. **Change what you need**:
   - factory defaults, limits and register layout: the tables at the top of
     [`TE20-Modbus/main.c`](TE20-Modbus/main.c) (`cfgDef`, `cfgMin`, `cfgMax`);
   - regulation (hysteresis, automatic fan steps, window behaviour): `regulate()`;
   - display and keys: `display()` and `onKey()`;
   - pins and hardware helpers: [`Library/TE20_hw.h`](Library/TE20_hw.h).

   See **[docs/configuration.md](docs/configuration.md)** for the common changes, step by step.
3. **Bump `Ver`** in `main.c` so the supervisor (register 0) and the bootloader can tell your build
   apart.
4. **Build**:
   - **MPLAB X**: *File → Open Project…* → `TE20-Modbus`, configuration `default`, **Build**.
     The HEX lands in `TE20-Modbus/dist/default/production/TE20-Modbus.production.hex`.
   - **VS Code**: open `TE20-Modbus/TE20-Modbus.code-workspace` (it also mounts `Library/`) and run
     **MPLAB: Build**.
   - **Command line** (after MPLAB X has built the project once, which generates the
     machine-specific `nbproject/Makefile-local-default.mk` and `.generated_files/`):
     ```powershell
     make -C TE20-Modbus build
     ```
5. **Check the size** before uploading — see below.

Generated build output (`build/`, `dist/`, `out/`, `_build/`, `cmake/`, `.generated_files/`) is
git-ignored — don't commit it.

> ⚠️ **The application must stay below the bootloader, which lives at 0x3E00** (15 872 bytes).
> The V3 thermostat builds to **15 723 bytes of flash** (text + data) and about **720 bytes of RAM**
> with the free XC8 v3.10 at `-O2` — **149 bytes of headroom**. The free compiler ignores `-Os`; the
> PRO compiler produces a smaller image. Check the program-memory figure after *every* build.

---

## Loading the firmware onto the thermostat

The TE20 has a **resident bootloader**, so no programmer is needed: you flash it **through the same
RS485 bus** it uses for Modbus. You need a **USB → RS485 adapter**, the **Bootloader** PC
application from <https://download.gevaelettronica.it/Hotel/> and the `.hex` from the build.

Step by step: **[docs/firmware-upload.md](docs/firmware-upload.md)**.

---

## Hardware layer in brief

Everything the application touches is in [`Library/TE20_hw.h`](Library/TE20_hw.h) — read that file
rather than guessing names.

| Macro / function | What it does |
|------------------|--------------|
| `initHw()` | MCC peripherals, 1 ms tick (TC3), ADC, display drivers. Call it once. |
| `millis()`, `delay(ms)` | 1 ms tick. In the Modbus firmware wait with `delay_modbus()`. |
| `timer1ms_callback` | Function called every 1 ms from the tick ISR — the Modbus firmware hooks `PetitModBus_TimerValues` here. |
| `Key(&k)` | `true` once per touch; `k` = `0` fan, `1` ▼, `2` ▲. |
| `ReadTempStart()` / `ReadTempEnd()` | Non-blocking SHT4x read (≥ 10 ms apart); results in `degC` (0.1 °C) and `pRH` (%). `ReadTemp()` does both with a 10 ms wait. |
| `ADC_Read()` | Ambient light sensor (ADC0). |
| `print(value, mode, dots)` | Number on the display: `mode 0` = temperature `dd.d`, `mode 1` = 3 digits; `dots` = pixels lit top-right. |
| `prn()` / `prn_space()` / `IS31FL3730_update()` | Characters `0…9`, `A…Z` in the 4×8 font, then push the buffer. |
| `IS31FL3730_set_bright(0…127)` | Display brightness. |
| `play(freq, ms)` | Buzzer tone; notes `DO4 … SI7` in the header. Non-blocking. |
| `SetV1/2/3`, `ResV1/2/3`, `SetValv`, `ResValv` | Fan speed outputs and valve. |
| `SetVibro` / `ResVibro` | Vibration motor. |
| `ckIn1`, `ckIn2`, `Button` | Window contact, second input, setup button. |
| `set_TxEn` / `res_TxEn` | RS485 transmit enable. |
| `readEEPROM` / `writeEEPROM` (+ `_block`) | Interrupt-safe EEPROM access (blocking). |

---

| | |
|---|---|
| ![GEVA TE20 sketch](images/TE20_sketch.jpg) | ![GEVA TE20 sketch](images/TE20_sketch_B.jpg) |

## Buy / contact

- Website: <https://shop.gevaelettronica.it>
- Email: info@gevaelettronica.it
- Bootloader and tools: <https://download.gevaelettronica.it/Hotel/>
- Companion device: **[GEVA TR20](https://github.com/geva-elettronica/TR20)** RFID reader and keypad — same bus, same
  bootloader.

## License

The GEVA firmware and the hardware layer are released under the **MIT** license — see
[LICENSE](LICENSE).

Third-party components keep their own licenses and attribution, in their source headers:

- `Library/PetitModbus/` — Petit Modbus RTU slave by **Firat Deveci**, with GEVA modifications.
- `*/mcc_generated_files/` and the QTouch libraries — **Microchip Technology Inc.**, usable
  exclusively with Microchip products under Microchip's own terms.
