# AGENTS.md — Programming guide for the GEVA TE20

> This file is written for **LLMs and AI coding agents** (Claude Code, Cursor, Copilot, …) that
> modify or extend the **TE20** firmware. It is equally useful to human developers. If you are
> generating C code for this board, follow these rules.

## What the board is

The **TE20** is a wall-mounted fan-coil room thermostat for hotel rooms, made by GEVA Elettronica.
It regulates by itself and talks to a supervisor over **RS485 / Modbus RTU**.

| | |
|---|---|
| MCU | **ATmega328PB** (AVR 8-bit), 32 KB flash, 2 KB RAM, 1 KB EEPROM |
| Clock | 16 MHz crystal, **`CLKPR` = /2 → F_CPU = 8 MHz** (3.3 V: 16 MHz is out of SOA) |
| Display | 16 × 8 LED matrix, two **ISSI IS31FL3730** on I²C (0x60, 0x63) |
| Sensors | **Sensirion SHT4x** (I²C) temperature + humidity, light sensor on **ADC0** |
| Keys | 3 capacitive keys via Microchip **QTouch / PTC**: `0` fan, `1` ▼, `2` ▲ |
| Outputs | fan speeds **V1** (PB0), **V2** (PD5), **V3** (PD3), **valve** (PC2), buzzer (PB1), vibration (PD2, active low) |
| Inputs | **In1** (PB2, window contact), **In2** (PC1), setup button (PC3, active low) |
| Bus | RS485 half duplex on USART0, `TxEn` on `PORTE2` |
| Toolchain | **MPLAB XC8 v3.10** (AVR), MPLAB X v6.30 or the MPLAB VS Code extensions |
| Upload | resident bootloader over RS485 — see [docs/firmware-upload.md](docs/firmware-upload.md) |

Two projects share one `Library/`:

- **`TE20-Modbus/`** — the production firmware (stand-alone thermostat, Modbus RTU slave).
- **`TE20-Test/`** — a bench-test firmware with no Modbus; the smallest complete example.

## Golden rules

1. **Read [`Library/TE20_hw.h`](Library/TE20_hw.h) before writing code.** Every pin, macro, note
   constant and function lives there. Never hard-code a pin when a macro exists.
2. **Init in this order**, once, at the top of `main()`:
   ```c
   cli();
   clock_prescale_set(clock_div_2);   // 16 MHz / 2 = 8 MHz, must match F_CPU
   initHw();                          // MCC peripherals, 1 ms tick, ADC, display
   timer1ms_callback = PetitModBus_TimerValues;   // Modbus firmware only
   ```
3. **The Modbus timer is driven by `timer1ms_callback`.** Unlike the TR20, `TE20_hw.c` does not use
   a `PROJECT_TIMER_UART_CALL` macro: the 1 ms ISR calls the function pointer `timer1ms_callback`.
   Without the assignment above `PetitModbusTimerValue` never advances and the slave never answers.
4. **`F_CPU` is 8 MHz**, defined in `mcc_generated_files/system/cpu.h`. If you change the clock you
   must revisit `F_CPU`, `ubrrTab[]` in `main.c`, `OCR3A` in `TE20_hw.c`, `play()` — **and** the
   bootloader's expectations.
5. **The application must fit below 0x3E00** (15 872 bytes). V3 uses **15 723 bytes** (text + data)
   with the free XC8 at `-O2` — **149 bytes free**. The free compiler ignores `-Os`. Check the size
   after every change and be ready to remove something to add something.
6. **Never block the main loop.** Wait with `delay_modbus()`, never `delay()`. Read the SHT4x with
   `ReadTempStart()` + `ReadTempEnd()` ≥ 10 ms later, not with `ReadTemp()` (which blocks 10 ms).
   Do not wait for the EEPROM in the loop — see below.
7. **Output macros are single statements here** (`SetV1` = `SetBit(PORTB,0)`), but brace `if`/`else`
   anyway: the companion TR20 has two-statement macros and the habit avoids bugs when code moves.

## Modbus firmware structure (`TE20-Modbus/main.c`)

`define.h` is the single include. It defines `TR20_WIEGAND_PROJECT` so that
`Library/PetitModbus/PetitModbusPort.c` does **not** include `TR20_hw.h` (absent here).

Registers are **16-bit words**, accessed with `REG(n)` = `PetitRegisters[n].ActValue`, and the
settings with `CFG(i)` = `REG(16 + i)`. The full map is in
[docs/modbus-register-map.md](docs/modbus-register-map.md); update it in the same commit as any
layout change.

Main loop, in this order:

1. `ProcessPetitModbus()` — **every iteration, first**.
2. `checkRegs()` — clamps settings to `cfgMin`/`cfgMax`, detects a new room mode (resets the guest
   choices), clamps guest offset and fan choice.
3. `eePump()` — non-blocking EEPROM mirror of the settings (one byte per pass).
4. identify command (reg 13).
5. SHT4x state machine: start → 15 ms → read → 2 s.
6. keys (`Key()`), only in *Occupied*; auto-repeat of ▲ ▼.
7. every 200 ms: inputs and window, light and brightness, `regulate()`, `fanSequencer()`, status
   registers, `display()`.

## EEPROM without slowing the bus

`writeEEPROM()` in the HAL **waits ~3.4 ms** per byte — fine at boot, not in the loop. The loop uses
`eePump()`: it reads one byte of the EEPROM mirror, and if it differs from the register and `EEPE`
is clear, it **starts** the write (`EEMPE` then `EEPE` within 4 cycles, interrupts off for those two
instructions) and returns. Keep it that way. EEPROM map: 1–6 bus parameters (shared with the
bootloader — **do not reuse 1–4**), 15 signature `EE_MAGIC`, 16…39 settings.

## Thermostat rules worth preserving

- Room mode (reg 10) is **not saved** and is **Occupied at power-up**.
- Keys work **only in Occupied**; CheckOut / CheckIn run AUTO fan up to their max.
- Max fan speed 0 = fan coil off in that mode.
- Fan speed changes go through all-off with a 0.5 s pause (`fanSequencer()`); never energise two
  speed outputs together.
- Window open (In1, polarity in reg 27) stops valve and fan.
- 5 failed sensor reads → fault: outputs off, `ERR` on the display, reg 9 bit 1.

Details: [docs/thermostat.md](docs/thermostat.md).

## Interrupts in use

| Vector | Purpose |
|--------|---------|
| `TIMER3_COMPA_vect` | **1 ms tick**: `mil++` and `timer1ms_callback()` |
| `TIMER1_COMPA_vect` | Buzzer square wave on PB1, self-stopping via `BuzzTime` |
| `USART0_RX_vect` | `ReceiveInterrupt(UDR0)` — PetitModbus RX with discard of other slaves' frames |
| `USART0_UDRE_vect` | Sends the next byte from the TX ring buffer |
| `USART0_TX_vect` | **TXC**: releases `TxEn` once the last byte has left the UART |

## RS485 transmit path — do not simplify it

Same design as the TR20: `putch()` fills a 100-byte ring and starts the first byte, `UDRE` feeds the
rest, and **only** the `TXC` interrupt calls `res_TxEn`. Simpler versions corrupted the bus with
transients. Do not write `UDR0` directly and never busy-wait on TXC inside an interrupt.

## Building

- **MPLAB X**: open `TE20-Modbus` (or `TE20-Test`), configuration `default`, Build. HEX in
  `dist/default/production/`.
- **VS Code**: open `TE20-Modbus/TE20-Modbus.code-workspace`; project in
  `.vscode/TE20-Modbus.mplab.json`. The extensions **do not install XC8**.
- **`make`** works after MPLAB X has generated `nbproject/Makefile-local-default.mk` and
  `.generated_files/` (machine paths, not committed).
- `mcc_generated_files/` comes from **MCC** (`.mc3`); hand edits are lost on regeneration
  (`F_CPU` in `cpu.h` is one of them — re-apply it after regenerating).

## Things that will bite you

- Forgetting `timer1ms_callback = PetitModBus_TimerValues;` — Modbus silently dead.
- `delay()` or `ReadTemp()` in the Modbus loop — the master times out.
- `writeEEPROM()` in the loop — 3.4 ms stalls per byte.
- Adding code without checking the flash figure: the bootloader limit at **0x3E00** is hard.
- Changing the order or meaning of settings without changing `EE_MAGIC`.
- Calling `print()` every loop — it is an I²C transfer; `display()` redraws only on change.

## Conventions for this repository

- Source comments are in **Italian**, documentation (`README.md`, `AGENTS.md`, `docs/`) in
  **English**.
- Keep `Library/` a sibling of the project folders: both projects include `../Library`.
- If you change the register layout, the EEPROM map or the setup sequence, update `docs/` in the
  same commit.
