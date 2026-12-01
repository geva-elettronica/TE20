# TE20 — Modbus RTU register map

The TE20 is a **Modbus RTU slave** on the RS485 bus. It regulates the room on its own; the
supervisor reads the measurements and writes the room mode and the settings.

| | |
|---|---|
| Protocol | Modbus RTU, 8 data bits, no parity, 1 stop bit |
| Supported functions | **03** read holding registers, **06** write single register, **16 (0x10)** write multiple registers |
| Register count | 30 holding registers, addresses **0…29** |
| Slave address | 0…255, set from the keys, stored in EEPROM — see [configuration.md](configuration.md) |
| Baud rate | 2400…250000, set from the keys |
| Firmware version | `Ver` in `TE20-Modbus/main.c` (currently **3**), in register 0 and EEPROM address 3 |

All registers are **16-bit words**, high byte first on the wire. Temperatures are in **tenths of a
degree Celsius** (`215` = 21.5 °C) and signed where noted.

## Measurements and status — read only

The firmware rewrites these every 200 ms; values written by the master are overwritten.

| Reg | Name | Unit / values |
|-----|------|---------------|
| **0** | Firmware version | `3` |
| **1** | Room temperature | 0.1 °C, calibration offset (reg 25) already applied |
| **2** | Relative humidity | % (0…100) |
| **3** | Ambient light | 0…100 |
| **4** | Inputs | bit0 `In1`, bit1 `In2`, bit2 **window open** (after polarity / enable, reg 27) |
| **5** | Fan speed running | 0 off, 1, 2, 3 |
| **6** | Valve | 0 closed, 1 open |
| **7** | Active setpoint | 0.1 °C — setpoint of the current mode, plus the guest offset in *Occupied* |
| **8** | — | reserved (0) |
| **9** | Status | bit0 **demand** (valve open), bit1 **sensor fault** (5 failed reads in a row), bit2 **stopped by window** |

## Room mode and guest choices — read / write, not saved

| Reg | Name | Values |
|-----|------|--------|
| **10** | **Room mode** | **0** CheckOut, **1** CheckIn, **2** Occupied. **Always 2 at power-up.** Other values are ignored. |
| **11** | Guest setpoint offset | 0.1 °C, signed, limited to ± reg 24. Changed by ▲ ▼ in 0.5 °C steps. |
| **12** | Guest fan choice | 0 AUTO, 1…3 fixed speed, limited to reg 21. Changed by the fan key. |
| **13** | Command | write **1** → beep (to find the device on site); clears itself |
| 14–15 | — | reserved |

Writing a **different** room mode resets registers 11 and 12 to 0 (a new guest starts from the
defaults). Registers 11 and 12 can also be written by the supervisor, in any mode; they only take
effect in *Occupied*.

## Settings — read / write, stored in EEPROM

| Reg | Name | Default | Range |
|-----|------|---------|-------|
| **16** | Setpoint **CheckOut** | 170 (17.0 °C) | 50…350 |
| **17** | Max fan speed **CheckOut** | 1 | 0…3 |
| **18** | Setpoint **CheckIn** | 200 (20.0 °C) | 50…350 |
| **19** | Max fan speed **CheckIn** | 2 | 0…3 |
| **20** | Setpoint **Occupied** | 210 (21.0 °C) | 50…350 |
| **21** | Max fan speed **Occupied** | 3 | 0…3 |
| **22** | Season | 0 | **0** winter / heating, **1** summer / cooling |
| **23** | Hysteresis | 5 (0.5 °C) | 1…50 |
| **24** | Guest setpoint range (±) | 30 (3.0 °C) | 0…100 |
| **25** | Temperature calibration offset | 0 | −100…100 (signed) |
| **26** | Minimum display brightness | 2 | 0…100 |
| **27** | Options (bit field) | 0 | 0…7 |
| 28–29 | — | | reserved |

**Max fan speed 0** switches the fan coil **off** in that mode (valve closed, fan stopped).

Options, register 27:

| Bit | Meaning when set |
|-----|------------------|
| 0 | Window contact inverted: window **open when `In1` = 0** (default: open when `In1` = 1) |
| 1 | Window contact ignored |
| 2 | Keys silent (vibration only) |

Out-of-range values are **clamped** to the limits in the table, and the clamped value is what you
read back. The limits and defaults are the `cfgMin`, `cfgMax` and `cfgDef` tables in
`TE20-Modbus/main.c`.

### How the settings are saved

The settings live in registers 16…27, which are mirrored in EEPROM from address **16**. On every
main-loop pass the firmware compares **one byte** of that block with the EEPROM; if it differs and
the EEPROM is idle, it **starts** the write (≈ 3.4 ms, carried out by the hardware) and returns
immediately. Nothing ever waits for the EEPROM, so Modbus answers are not delayed. A full rewrite of
all 24 bytes completes in well under a tenth of a second, and an unchanged value is never rewritten.

A blank device (EEPROM signature at address 15 ≠ `0x5A`) loads the defaults at the first power-up.

## Examples

Slave address 12, values in decimal.

| Action | Function | Frame content |
|--------|----------|---------------|
| Read all measurements (regs 0–9) | 03 | start 0, count 10 |
| Guest checks in → *Occupied* | 06 | reg 10 = 2 |
| Guest checks out → *CheckOut* | 06 | reg 10 = 0 |
| Summer: cooling, setpoints 28 / 26 / 24 °C | 16 | start 16, count 7: `280, 1, 260, 2, 240, 3, 1` |
| Sensor reads 0.8 °C high | 06 | reg 25 = −8 (`0xFFF8`) |
| Window contact is normally-closed | 06 | reg 27 = 1 |
| Find the thermostat on site | 06 | reg 13 = 1 |
