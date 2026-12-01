# TE20 — configuration and customisation

Two kinds of configuration:

- **Bus parameters** (Modbus address, baud rate) — set **on the thermostat's own keys** at power-up.
- **Thermostat settings** (setpoints, max fan speeds, season, …) — written **over Modbus**, see
  [modbus-register-map.md](modbus-register-map.md).

Both are kept in the ATmega328PB internal EEPROM.

## EEPROM map

| Address | Bytes | Content |
|---------|-------|---------|
| 1 | 1 | Modbus slave address, **low** byte |
| 2 | 1 | Modbus slave address, **high** byte (always 0) |
| 3 | 1 | **firmware version** (`Ver` in `main.c`) — rewritten at every boot |
| 4 | 1 | **firmware type**: `4` = Modbus |
| 5 | 1 | **baud rate index** (table below) |
| 6 | 1 | reserved |
| 15 | 1 | settings signature `0x5A` — anything else loads the factory defaults |
| 16…39 | 24 | thermostat settings = Modbus registers 16…27, 16-bit little-endian |

Addresses 1–4 are the block the **bootloader** also reads, which is how the upload tool identifies
the device on the bus — do not repurpose them.

At the first boot of a blank device the firmware writes address `0`, baud index `6` (38400) and the
default thermostat settings.

## Setting address and baud rate from the keys

1. Keep the **setup button** pressed and power the thermostat up (or reset it).
2. The display shows the **Modbus address** (3 digits) with **4 dots** top-right.
   ▲ / ▼ change it (0…255, wraps around); the **fan key** confirms.
3. The display shows the **baud rate index** with **5 dots**. ▲ / ▼ change it (0…9); the **fan key**
   confirms.
4. Two notes play: the values are stored and the thermostat starts normally.

Every touch beeps and vibrates.

## Baud rate index

| Index | Baud rate | UBRR @ 8 MHz, U2X | Error |
|-------|-----------|-------------------|-------|
| 0 | 2400 | 416 | −0.1 % |
| 1 | 4800 | 207 | 0.2 % |
| 2 | 9600 | 103 | 0.2 % |
| 3 | 14400 | 68 | 0.6 % |
| 4 | 19200 | 51 | 0.2 % |
| 5 | 28800 | 34 | −0.8 % |
| 6 | 38400 | 25 | 0.2 % |
| 7 | 57600 | 16 | 2.1 % |
| 8 | 115200 | 8 | −3.5 % |
| 9 | 250000 | 3 | 0 % |

115200 is at the edge of what an 8 MHz AVR can do; 250000 is exact.

## Customising the firmware

Everything below is in [`TE20-Modbus/main.c`](../TE20-Modbus/main.c). After any change: bump
`Ver`, build, **check the flash size** (limit 15 872 bytes, see
[firmware-upload.md](firmware-upload.md)) and upload.

| You want to change… | Where |
|---------------------|-------|
| Factory defaults of the settings | `cfgDef[]` — one value per register 16…27 |
| Limits accepted from the bus | `cfgMin[]`, `cfgMax[]` |
| Mode at power-up | `REG(R_MODE) = MODE_OCCUPIED;` in `main()` |
| Setpoint step of ▲ / ▼ (0.5 °C) | `stepSetpoint(k == 2 ? 5 : -5)` in `onKey()` and the two `stepSetpoint(±5)` in the repeat block |
| Automatic fan thresholds (1.0 / 2.0 °C) | `if (err >= 10)`, `if (err >= 20)` in `regulate()` |
| Fan runs without demand (ventilation only) | the `else` branch of `if (demand)` in `regulate()` |
| Window behaviour / which input | the 200 ms block in `main()` (`winOpen = …`) and `regulate()` |
| Display timeout (3 s) | `Timer_init(&tmrView, 3000)` |
| Temperature read interval (2 s) | `Timer_tempo(&tmrTemp, 2000)` |
| Key sounds | `keyFeedback()` |
| Bus defaults of a blank device | the `if( Conf[2] == 0xff )` block |
| Setup sequence on the keys | `setupValue()` and the `if(Button)` block |

### Adding a setting

1. Add a `C_xxx` index **before** `CFG_N` and raise `CFG_N`; registers start at 16, so the last
   usable index is 13 (register 29).
2. Add its default, minimum and maximum to `cfgDef[]`, `cfgMin[]`, `cfgMax[]`.
3. Use it as `CFG(C_xxx)`. It is saved to EEPROM and clamped automatically.
4. **Change `EE_MAGIC`** if the layout of existing settings moves, so that devices in the field load
   the new defaults instead of misreading the old block.
5. Update [modbus-register-map.md](modbus-register-map.md).

### Mind the flash

The thermostat uses almost all the space below the bootloader. Prefer integer arithmetic in tenths
of a degree, avoid `printf` and floating point, and measure after each change. The free XC8 ignores
`-Os`; if you have a PRO licence, building with `-Os` gives back a lot of room.
