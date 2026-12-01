---
name: te20-firmware
description: Use when writing or modifying C firmware for the GEVA TE20 fan-coil room thermostat (ATmega328PB, RS485 Modbus RTU slave, IS31FL3730 LED matrix, SHT4x sensor, QTouch keys, XC8 / MPLAB X). Covers the hardware layer, the timer1ms_callback Modbus tick, the non-blocking EEPROM and sensor reads, the room modes (CheckOut / CheckIn / Occupied), the register map, the 0x3E00 bootloader flash limit and the build with MPLAB X or the MPLAB VS Code extensions.
---

# GEVA TE20 firmware

You are writing firmware for the **GEVA TE20** — a fan-coil room thermostat with a 16×8 LED matrix,
three touch keys, valve and three fan speeds, acting as a **Modbus RTU slave** on an RS485 bus.
ATmega328PB, **F_CPU = 8 MHz** (16 MHz crystal, `CLKPR` = /2), **MPLAB XC8 v3.10** under MPLAB X
v6.30+ or the MPLAB VS Code extensions (which do **not** install XC8).

## Read these first
- [`AGENTS.md`](../../../AGENTS.md) — the full guide; this skill is its short form.
- [`Library/TE20_hw.h`](../../../Library/TE20_hw.h) — every pin macro and function.
- [`docs/modbus-register-map.md`](../../../docs/modbus-register-map.md) — the register layout.
- [`docs/thermostat.md`](../../../docs/thermostat.md) — the regulation rules.

## Layout
- `TE20-Modbus/` — production thermostat (Modbus RTU slave).
- `TE20-Test/` — bench test, no Modbus.
- `Library/` — `TE20_hw.*`, `IS31FL3730.*`, `font.*`, `Timer.*`, `PetitModbus/`; included as
  `../Library`, keep it a sibling.

## Non-negotiable rules

1. Init: `cli(); clock_prescale_set(clock_div_2); initHw();` then, in the Modbus firmware,
   `timer1ms_callback = PetitModBus_TimerValues;` — without it Modbus never answers.
2. Main loop starts with `ProcessPetitModbus()`; never block: `delay_modbus()` not `delay()`,
   `ReadTempStart()` / `ReadTempEnd()` not `ReadTemp()`, settings saved only by `eePump()` (never
   `writeEEPROM()` in the loop).
3. Registers are words: `REG(n)`, settings `CFG(i)` = `REG(16+i)` with limits in `cfgMin` /
   `cfgMax` and defaults in `cfgDef`. New setting → raise `CFG_N`, fill the three tables, change
   `EE_MAGIC` if existing settings move, update the docs.
4. Room mode (reg 10) is not saved, is *Occupied* (2) at power-up; keys only in *Occupied*.
5. Fan speeds change through all-off with a pause (`fanSequencer()`); never two speed outputs on.
6. EEPROM 1–4 belongs to the bootloader too; do not reuse it.
7. **Flash below 0x3E00 (15 872 bytes).** V3 = 15 723 (text + data), 149 free, free XC8 `-O2`
   (`-Os` needs PRO). Measure with `avr-size` after every change.
8. Do not simplify the RS485 TX path: only the TXC interrupt releases `TxEn`.
9. Comments in Italian, docs in English.
