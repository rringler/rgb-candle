# RGB Candle

An RGB candle running ESPHome over Thread on a **Seeed Studio XIAO nRF52840**.

<table>
  <tr>
    <td width="33.3%"><img src="images/1.jpg" alt="Candle" width="100%"></td>
    <td width="33.3%"><img src="images/2.jpg" alt="Christmas Star" width="100%"></td>
    <td width="33.3%"><img src="images/3.jpg" alt="Christmas Tree" width="100%"></td>
  </tr>
</table>

## Features

* **Home Assistant** — Fully compatible with Home Assistant over Thread, like any other ESPHome device.
* **Swappable Tops** — Print any model to use as the top of the candle (`flame.stl`, `star.stl`, `tree.stl`, or design your own using the mount dimensions below).
* **Various Effects** — Realistic **Candle Flicker** (tunable depth, speed, and dip rate) and **Christmas** mode (cycling red, green, and blue).
* **Battery Life** — 20–50 hours from initial measurements on a 250 mAh LiPo, depending on brightness and color.

---

## Bill of Materials

See **[`electronics/BOM.md`](electronics/BOM.md)** for a complete orderable BOM with exact MPNs, globally stocked equivalents, and links to Octopart, DigiKey, Mouser, Seeed Studio, and AliExpress.

Quick summary (per candle):
* **Seeed Studio XIAO nRF52840** (`102010448`, non-Sense recommended for lowest idle power)
* **5 mm 4-pin Common-Anode RGB LED** (`OSTAMA51A5A`, `OSTBEA5MC2B`, `OSTAPA57E1A`, or Kingbright `WP154A4SEJ3VBDZGC/CA`)
* **Resistors (1/4 W or 1/8 W):** Red (`D7`) = **330 Ω**, Green (`D0`) = **180 Ω**, Blue (`D1`) = **150 Ω** *(adjust for your LED's $V_f$ at 3.3 V; keep pin sink current ≤ 15 mA)*
* **Akyga LP601730** (or any `601730` 250 mAh 3.7 V LiPo with JST-PH 2.0 mm plug)
* **2-pin JST-PH 2.0 mm header** (`B2B-PH-K-S`)
* **2.54 mm FR4 perfboard** + optional **4-pin 2.54 mm machined-pin female header** (for swappable LEDs)
* **White PETG filament**

> [!CAUTION]
> **Check LiPo Polarity Before Plugging In:** JST-PH 2.0 mm battery wire polarity varies across LiPo vendors. Always verify Red (`+`) and Black (`-`) align with `BAT+` and `BAT-` (bottom pads on the XIAO nRF52840) before connecting the battery.

> [!IMPORTANT]
> **Common-Anode LED Required:** The LED common pin connects to `3V3` and the nRF52840 sinks current active-low (`NRF_DRIVE_H0S1`, `inverted: true`). If Green and Blue are swapped on your chosen LED, toggle the **Swap Green and Blue** switch in Home Assistant.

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

---

## 3D Printing & Swappable Top Dimensions

All STL models are in [`cad/`](cad/) (`base.stl`, `flame.stl`, `star.stl`, `tree.stl`) and printed in white PETG (white/translucent PLA also works indoors).

* **`base.stl`:** 42.0 mm OD × 25.4 mm H, 1.5 mm wall (39.0 mm ID cavity, bottom `601730` LiPo cradle at `Z = 1.6–8.5 mm`, top snap groove at `Z = 23.8–25.4 mm`).
* **Swappable Top Interface (for designing custom tops):**
  * Outer flange: **42.0 mm OD** (`Z = 2.2 mm`)
  * Snap-fit collar: **39.4 mm OD** (`Z = 0.2–0.8 mm`)
  * Center LED opening: **13.0 mm ID** (`Z = 0.0–1.4 mm`)
  * Heights: `flame.stl` = 21.8 mm, `star.stl` = 43.4 mm, `tree.stl` = 41.0 mm

---

## Firmware Build & Flashing

### Prerequisites
* **ESPHome ≥ 2026.11.0** (tested with ESPHome `2026.12.3` and `sdk-nrf 2.9.2`)
* A working Home Assistant **Thread Border Router (OTBR)** with IPv6 routing

### 1. Configure Secrets

Copy [`firmware/secrets.yaml.example`](firmware/secrets.yaml.example) to `firmware/secrets.yaml` and fill in your Thread Active Operational Dataset TLV from Home Assistant (**Settings → Devices & Services → Thread → Configure → (i) info icon → Active dataset TLVs**):

```bash
cp firmware/secrets.yaml.example firmware/secrets.yaml
```

### 2. Compile Firmware

Using Docker (mount a persistent `/cache` volume — the first build downloads `sdk-nrf v2.9.2` and takes ~10–12 minutes; cached builds take ~3 minutes):

```bash
docker run --rm \
  -v "$(pwd)/firmware:/config" \
  -v "$(pwd)/firmware/.esphome-build/cache:/cache" \
  -e PLATFORMIO_CORE_DIR=/cache/platformio \
  -e ESPHOME_DATA_DIR=/cache/esphome \
  ghcr.io/esphome/esphome compile /config/tea-light.yaml
```

> [!NOTE]
> The Thread + MCUboot dual-slot image uses ~96% of flash (~7.4 KB headroom). ESPHome Noise API encryption (`noise-c` + `libsodium`) overflows flash by ~16.8 KB, which is why `api:` is unencrypted (Thread already encrypts link/network traffic with AES-128-CCM).

### 3. Initial USB Flash (UF2 Bootloader)

1. Connect the XIAO nRF52840 via USB-C.
2. **Double-tap the reset button** — a USB drive (`XIAO-SENSE` / `XIAO-BLE`) will mount on your computer.
3. Copy `firmware/.esphome-build/cache/esphome/build/tea-light/.pioenvs/tea-light/zephyr/zephyr.uf2` onto the mounted drive. The board flashes and reboots automatically (the UF2 includes the second-stage MCUboot bootloader for future OTA updates).

### 4. Subsequent OTA Updates (Thread)

After the initial USB flash, update wirelessly over Thread/IPv6 with `esphome upload /config/tea-light.yaml`. `xiao_thread_low_power` automatically speeds up OpenThread polling to 250 ms during DFU and restores the 1 s idle poll period 60 seconds after completion.

### Debugging via USB Serial

Serial logging is disabled (`baud_rate: 0`) by default to maximize battery life. To temporarily enable USB CDC logs during bring-up, create a gitignored `firmware/tea-light.local.yaml` that includes `tea-light.yaml` and overrides `logger: baud_rate: 115200`.
