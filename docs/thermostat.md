# TE20 — thermostat behaviour

This is what `TE20-Modbus` does, and where in [`main.c`](../TE20-Modbus/main.c) to change it.

## Regulation — `regulate()`

Every 200 ms, with the latest temperature (read every 2 s):

1. **Setpoint** = setpoint of the current mode (reg 16 / 18 / 20); in *Occupied* plus the guest
   offset (reg 11). Published in reg 7.
2. **Error** = how far the room is from the setpoint *in the direction that needs energy*:
   - winter (reg 22 = 0): `setpoint − temperature`
   - summer (reg 22 = 1): `temperature − setpoint`
3. **Demand** (valve open):
   - switches **on** when the error reaches the **hysteresis** (reg 23, default 0.5 °C);
   - switches **off** when the error drops to 0 (setpoint reached);
   - is forced **off** when the window is open, the sensor is faulty or the mode's max fan speed is 0.
4. **Fan speed** while there is demand:
   - **AUTO**: speed 1 below 1.0 °C of error, speed 2 from 1.0 °C, speed 3 from 2.0 °C; stepping
     down needs 0.3 °C less, so the fan does not hunt around a threshold;
   - **guest choice** (reg 12 = 1…3, *Occupied* only): that speed;
   - always **capped** at the mode's max fan speed (reg 17 / 19 / 21).

   With no demand the fan is off. The fan is **thermostated**: it runs only together with the valve.
5. **Fan outputs**: a speed change always goes through "all off" and waits 0.5 s before the new
   speed, so two windings are never powered together.

## Room modes

| Mode | Keys | Fan |
|------|------|-----|
| **0 CheckOut** | ignored | AUTO up to reg 17 |
| **1 CheckIn** | ignored | AUTO up to reg 19 |
| **2 Occupied** | active | AUTO or guest choice, up to reg 21 |

The mode is **not saved**: at every power-up the thermostat starts in *Occupied*, so a room never
stays locked after a power cut. The supervisor re-sends the mode when it needs another one.

## Keys — `onKey()` (Occupied only)

| Key | First touch | Further touches (within 3 s) |
|-----|-------------|------------------------------|
| ▲ / ▼ | shows the setpoint | setpoint ± 0.5 °C, held down repeats every 0.2 s after 1 s |
| fan | shows the fan choice | AUTO → 1 → … → max → AUTO |

Each touch gives a vibration pulse and a beep (beep off with option bit 2). After 3 s without
touches the display returns to the temperature.

## Display — `display()`

| Shows | When | Top-right dots |
|-------|------|----------------|
| room temperature `dd.d` | normally | running fan speed (0–3 dots) |
| setpoint `dd.d` | after ▲ / ▼ | 8 dots |
| `F A`, `F 1`, `F 2`, `F 3` | after the fan key | — |
| `OFF` | fan key, when max fan speed of *Occupied* is 0 | — |
| `ERR` | temperature sensor not answering (5 reads in a row) | — |

Brightness follows the ambient light (reg 3), never below reg 26, and at least 40 while the guest is
adjusting. The display is redrawn only when its content changes (no idle I²C traffic).

## Window contact

`In1` is the window contact. With the window open (reg 4 bit 2) valve and fan stop immediately and
restart when it closes. Polarity and enable are in reg 27, bits 0 and 1. `In2` is published in
reg 4 bit 1 and not used by the regulation.

## Sensor

The SHT4x is read in two steps — `ReadTempStart()`, then `ReadTempEnd()` 15 ms later — so the
10 ms conversion never blocks the bus. After 5 failed reads in a row the thermostat stops (valve
closed, fan off), shows `ERR` and sets reg 9 bit 1; the first good read clears it.
