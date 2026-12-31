# RGB Candle

A battery-powered RGB tea light running **ESPHome** on a **Seeed Studio XIAO nRF52840**, supporting both **Thread** (with Home Assistant native API + UDP OTA) and **Zigbee** (ZHA / Zigbee2MQTT).

<table>
  <tr>
    <td width="33.3%"><img src="images/1.jpg" alt="Candle" width="100%"></td>
    <td width="33.3%"><img src="images/2.jpg" alt="Christmas Star" width="100%"></td>
    <td width="33.3%"><img src="images/3.jpg" alt="Christmas Tree" width="100%"></td>
  </tr>
</table>

## Features

* **Home Assistant Ready** — Native ESPHome API over Thread ([`firmware/tea-light-thread.yaml`](firmware/tea-light-thread.yaml)) or sleepy battery Zigbee end-device ([`firmware/tea-light-zigbee.yaml`](firmware/tea-light-zigbee.yaml)) for ZHA / Zigbee2MQTT ≥ 2.8.0.
* **Swappable Tops** — Snap-fit tops (`flame.stl`, `star.stl`, `tree.stl`) or design your own using the interface dimensions below.
* **Realistic Effects** — Smoothstep shimmer + randomized dip **Candle Flicker** (with tunable depth, speed, and dip rate) and **Christmas** R/G/B mode.
* **Low-Power Design** — Suspends the onboard QSPI flash (`p25q16h`) on boot (`xiao_qspi_sleep`) and throttles loop intervals when idle (20–50 hours on a 250 mAh LiPo depending on brightness and color).

---

## Hardware & Bill of Materials

See **[`electronics/BOM.md`](electronics/BOM.md)** for the full orderable BOM with exact MPNs, globally stocked equivalents, and links to Octopart, DigiKey, Mouser, Seeed Studio, and AliExpress.

Quick summary (per candle):
* **Seeed Studio XIAO nRF52840** (`102010448`, non-Sense recommended for lowest idle draw)
* **5 mm 4-pin Common-Anode RGB LED** (`OSTAMA51A5A`, `OSTBEA5MC2B`, `OSTAPA57E1A`, or Kingbright `WP154A4SEJ3VBDZGC/CA`)
* **Resistors (1/4 W or 1/8 W):** Red (`D7`) = **330 Ω**, Green (`D0`) = **180 Ω**, Blue (`D1`) = **150 Ω** *(adjust for your LED's $V_f$ at 3.3 V; keep pin sink current ≤ 15 mA)*
* **250 mAh 3.7 V LiPo (`601730` / Akyga `LP601730`)** + **2-pin JST-PH 2.0 mm header** (`B2B-PH-K-S`)
* **Optional 4-pin 2.54 mm machined female header** (for swappable LEDs)
* **Custom PCB** *(recommended)* **or 2.54 mm FR4 perfboard**
* **White PETG filament**

> [!CAUTION]
> **Check LiPo Polarity Before Plugging In:** JST-PH 2.0 mm battery wire polarity varies by vendor. Always verify Red (`+`) and Black (`-`) align with `BAT+` and `BAT-` on the XIAO nRF52840 before connecting the battery.

> [!IMPORTANT]
> **Common-Anode LED Required:** The LED common pin connects to `3V3` and the nRF52840 sinks current active-low (`NRF_DRIVE_H0S1`, `inverted: true`). If Green and Blue are swapped on your LED, toggle the **Swap Green and Blue** switch in firmware/Home Assistant.

### Wiring Pinout

| XIAO nRF52840 Pin | Zephyr GPIO | Function | Series Resistor |
|---|---|---|---|
| `3V3` | — | RGB LED Common Anode (`+`) | None |
| `D7` | `P1.12` | Red Cathode (active-low PWM) | 330 Ω |
| `D0` | `P0.02` | Green Cathode (active-low PWM) | 180 Ω |
| `D1` | `P0.03` | Blue Cathode (active-low PWM) | 150 Ω |
| `BAT+` *(bottom pad)* | — | LiPo Positive (JST-PH Pin 1) | None |
| `BAT-` *(bottom pad)* | — | LiPo Negative (JST-PH Pin 2) | None |

In [`electronics/layout.png`](electronics/layout.png) (viewed from the top/LED side, with the XIAO mounted underneath), solid lines indicate top-side routing and dashed lines indicate bottom-side/under-board connections; the 4-pin LED header from top to bottom is `Blue`, `Green`, `3V3 (CA)`, `Red`.

### Custom PCB (Recommended)

Instead of cutting perfboard and hand-wiring jumpers, a DRC-verified **35.0 mm circular 2-layer KiCad 9 PCB** is included in [`electronics/pcb/`](electronics/pcb/) sized to fit both the **39.0 mm IKEA-sized base** (`base_39mm.stl`, 36.2 mm ID) and the original 42.0 mm `base.stl` (XIAO on `B.Cu`, centered RGB LED + resistors + JST-PH + optional `5V`/`GND` charge pads `J3` on `F.Cu`).

Ready-to-upload Gerber archives:
* **OSH Park** (3× bare boards, US): [`electronics/pcb/rgb-candle_OSHPark.zip`](electronics/pcb/rgb-candle_OSHPark.zip)
* **JLCPCB / PCBWay / Aisler** (5–12+ batches): [`electronics/pcb/rgb-candle_JLCPCB_PCBWay_Aisler.zip`](electronics/pcb/rgb-candle_JLCPCB_PCBWay_Aisler.zip)

---

## 3D Printing & Swappable Top Dimensions

All STL models are in [`cad/`](cad/) (`base.stl`, `flame.stl`, `star.stl`, `tree.stl`) and designed for white PETG (translucent/white PLA also works indoors).

* **`base.stl` (original 42 mm):** 42.0 mm OD × 25.4 mm H, 1.5 mm wall (39.0 mm ID cavity, bottom `601730` LiPo cradle at `Z = 1.6–8.5 mm`, top snap groove at `Z = 23.8–25.4 mm`).
* **`base_39mm.scad` / `base_39mm.stl` (standard/IKEA 39 mm):** Parametric OpenSCAD 39.0 mm OD × 25.4 mm H base (36.2 mm ID cavity for the 35.0 mm custom PCB, `601730` LiPo cradle with wire exit notch, and parameterized bottom cutout hook for IKEA SKATGÅS charging contacts).
* **Swappable Top Interface (for designing custom tops):**
  * Outer flange: **42.0 mm OD** (`Z = 2.2 mm`)
  * Snap-fit collar: **39.4 mm OD** (`Z = 0.2–0.8 mm`)
  * Center LED opening: **13.0 mm ID** (`Z = 0.0–1.4 mm`)
  * Heights: `flame.stl` = 21.8 mm, `star.stl` = 43.4 mm, `tree.stl` = 41.0 mm

---

## Firmware Build & Flashing

### Prerequisites
* **ESPHome ≥ 2026.11.0** (tested with ESPHome `2026.12.3` and `sdk-nrf 2.9.2`)
* For **Thread**: a Home Assistant Thread Border Router (OTBR) with IPv6 routing
* For **Zigbee**: ZHA or Zigbee2MQTT ≥ 2.8.0

### Thread vs. Zigbee Variants

| Feature | Thread (`tea-light-thread.yaml`) | Zigbee (`tea-light-zigbee.yaml`) |
|---|---|---|
| Home Assistant Integration | Native ESPHome API (full RGB Light + effects + Battery Voltage) | ZHA / Zigbee2MQTT ≥ 2.8.0 (8 endpoints: Power, Flicker, Christmas, Brightness, R, G, B, Flicker Depth) |
| OTA Updates | UDP `zephyr_mcumgr` over Thread (auto fast-poll 250 ms during DFU) | USB UF2 |
| Flash / RAM (`xiao_ble`) | 99.5% of MCUboot swap (`387,263 / 389,120 B`, ~1.8 KB headroom) / 45.1% RAM | 42.1% Flash / 23.5% RAM |

> [!NOTE]
> * **Thread API encryption:** ESPHome Noise API encryption (`noise-c` + `libsodium`) overflows the dual-slot MCUboot flash partition by ~16.8 KB on `xiao_ble`. Thread already encrypts all link/network traffic with AES-128-CCM.
> * **Zigbee light & endpoints:** ESPHome's Zephyr/nRF52 Zigbee backend currently supports `switch`, `number`, `sensor`, and `binary_sensor` (max 8 endpoints), not native ZCL `light`. The Zigbee config keeps `candle_light` internal and drives it via 8 Zigbee endpoints.

### 1. Configure Secrets (Thread Only)

Copy [`firmware/secrets.yaml.example`](firmware/secrets.yaml.example) to `firmware/secrets.yaml` and fill in your Thread Active Operational Dataset TLV from Home Assistant (**Settings → Devices & Services → Thread → Configure → (i) info icon → Active dataset TLVs**):

```bash
cp firmware/secrets.yaml.example firmware/secrets.yaml
```

### 2. Compile Firmware

Using Docker (mount a persistent `/cache` volume — the first build downloads `sdk-nrf v2.9.2` and takes ~10–12 minutes; cached builds take ~3 minutes):

```bash
# Thread variant
docker run --rm \
  -v "$(pwd)/firmware:/config" \
  -v "$(pwd)/firmware/.esphome-build/cache:/cache" \
  -e PLATFORMIO_CORE_DIR=/cache/platformio \
  -e ESPHOME_DATA_DIR=/cache/esphome \
  ghcr.io/esphome/esphome compile /config/tea-light-thread.yaml

# Zigbee variant
docker run --rm \
  -v "$(pwd)/firmware:/config" \
  -v "$(pwd)/firmware/.esphome-build/cache:/cache" \
  -e PLATFORMIO_CORE_DIR=/cache/platformio \
  -e ESPHOME_DATA_DIR=/cache/esphome \
  ghcr.io/esphome/esphome compile /config/tea-light-zigbee.yaml
```

Compiled UF2 images are written to:
* Thread: `firmware/.esphome-build/cache/esphome/build/tea-light/.pioenvs/tea-light/zephyr/zephyr.uf2`
* Zigbee: `firmware/.esphome-build/cache/esphome/build/tea-light-zigbee/.pioenvs/tea-light-zigbee/zephyr/zephyr.uf2`

### 3. Initial USB Flash (UF2 Bootloader)

1. Connect the XIAO nRF52840 via USB-C.
2. **Double-tap the reset button** — a USB drive (`XIAO-SENSE` / `XIAO-BLE`) will mount on your computer.
3. Copy `zephyr.uf2` onto the mounted drive. The board will automatically flash and reboot (the Thread UF2 includes the second-stage MCUboot bootloader for future OTA updates).

### 4. Subsequent OTA Updates (Thread)

After the initial USB flash, Thread devices can be updated wirelessly over IPv6 using `esphome upload /config/tea-light-thread.yaml`. `xiao_thread_low_power` automatically speeds up OpenThread polling to 250 ms during DFU and restores the 1 s idle poll period 60 seconds after completion.

### Debugging via USB Serial

Serial logging is disabled (`baud_rate: 0`) by default to maximize battery life. To temporarily enable USB CDC logs during bring-up, create a gitignored `firmware/tea-light.local.yaml` that includes your variant and overrides `logger: baud_rate: 115200`.
