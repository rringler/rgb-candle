# Bill of Materials (BOM) — RGB Candle

Orderable parts list for building one RGB Candle (per-unit quantities), scoped to **DigiKey**, **Mouser**, and **AliExpress** so you can source everything from one or two carts.

> [!CAUTION]
> **LiPo Polarity Warning:** JST-PH 2.0 mm battery wire polarity is **not standardized** across LiPo vendors. Always verify Red (`+`) and Black (`-`) match `BAT+` and `BAT-` on the XIAO nRF52840 before plugging in the battery.

> [!IMPORTANT]
> **LED Type:** The RGB LED **must be Common Anode (CA)** — the common pin connects to `3V3` and the nRF52840 sinks current active-low (`NRF_DRIVE_H0S1`, `inverted: true`). If Green and Blue are swapped on your chosen LED, toggle the **Swap Green and Blue** switch in firmware/Home Assistant.

## Electronics BOM (Per Candle)

| Item | Qty | Spec / Notes | Primary MPN | Equivalent MPN(s) | Supplier Links |
|---|---:|---|---|---|---|
| **MCU** | 1 | Seeed Studio XIAO nRF52840 (non-Sense recommended for lowest idle power; 21 × 17.5 mm) | `102010448` | — | [DigiKey](https://www.digikey.com/en/products/result?keywords=102010448) · [Mouser](https://www.mouser.com/c/?q=102010448) · [AliExpress](https://www.aliexpress.com/w/wholesale-xiao-nrf52840.html) |
| **RGB LED (Common Anode)** | 1 | 5 mm THT, 4-pin, **Common Anode**, diffused/milky lens preferred (water-clear also works inside white PETG top) | Kingbright `WP154A4SEJ3VBDZGC/CA` | `OSTAMA51A5A`, `OSTBEA5MC2B`, `OSTAPA57E1A`, `WP154A4SUREQBFZGC` | [DigiKey](https://www.digikey.com/en/products/result?keywords=WP154A4SEJ3VBDZGC) · [Mouser](https://www.mouser.com/c/?q=WP154A4SEJ3VBDZGC) · [AliExpress](https://www.aliexpress.com/w/wholesale-5mm-rgb-led-common-anode-diffused.html) |
| **Resistor — Red (`D7` / `P1.12`)** | 1 | 330 Ω, 1/4 W (or 1/8 W), ±1% or ±5%, axial THT *(adjust for your LED's $V_f$ at 3.3 V; keep pin sink current ≤ 15 mA)* | `CF14JT330R` | `CFR-25JT-52-330R`, `RNMF14FTC330R` | [DigiKey](https://www.digikey.com/en/products/result?keywords=CF14JT330R) · [Mouser](https://www.mouser.com/c/?q=CFR-25JT-52-330R) · [AliExpress](https://www.aliexpress.com/w/wholesale-330-ohm-1-4w-resistor.html) |
| **Resistor — Green (`D0` / `P0.02`)** | 1 | 180 Ω, 1/4 W (or 1/8 W), ±1% or ±5%, axial THT | `CF14JT180R` | `CFR-25JT-52-180R`, `RNMF14FTC180R` | [DigiKey](https://www.digikey.com/en/products/result?keywords=CF14JT180R) · [Mouser](https://www.mouser.com/c/?q=CFR-25JT-52-180R) · [AliExpress](https://www.aliexpress.com/w/wholesale-180-ohm-1-4w-resistor.html) |
| **Resistor — Blue (`D1` / `P0.03`)** | 1 | 150 Ω, 1/4 W (or 1/8 W), ±1% or ±5%, axial THT | `CF14JT150R` | `CFR-25JT-52-150R`, `RNMF14FTC150R` | [DigiKey](https://www.digikey.com/en/products/result?keywords=CF14JT150R) · [Mouser](https://www.mouser.com/c/?q=CFR-25JT-52-150R) · [AliExpress](https://www.aliexpress.com/w/wholesale-150-ohm-1-4w-resistor.html) |
| **LiPo Battery** | 1 | 3.7 V LiPo w/ PCM & JST-PH 2.0 mm plug — `601730` 250 mAh (6 × 17 × 30 mm) recommended; DigiKey carries compact 100 mAh (`1570`); Mouser carries 250 mAh `502030` (`333428`, 20 mm wide) | `601730` (250 mAh) | Adafruit `1570` (100 mAh, DK `1528-1960-ND`), Soldered `333428` (250 mAh `502030`) | [DigiKey (100 mAh)](https://www.digikey.com/en/products/result?keywords=1528-1960-ND) · [Mouser (250 mAh)](https://www.mouser.com/c/?q=333428) · [AliExpress (601730)](https://www.aliexpress.com/w/wholesale-601730-lipo-battery-jst-ph.html) |
| **Battery Connector** | 1 | JST-PH 2.0 mm pitch, 2-pin THT male header (straight `B2B` or right-angle `S2B`) | `B2B-PH-K-S(LF)(SN)` | `S2B-PH-K-S(LF)(SN)` | [DigiKey](https://www.digikey.com/en/products/result?keywords=B2B-PH-K-S) · [Mouser](https://www.mouser.com/c/?q=B2B-PH-K-S) · [AliExpress](https://www.aliexpress.com/w/wholesale-jst-ph-2.0-2-pin-header.html) |
| **LED Socket (Optional)** | 1 | 4-pin (or cut-to-length) 2.54 mm machined-pin female header for swappable LEDs | Mill-Max `315-93-104-41-003000` | Generic 2.54 mm machined female strip | [DigiKey](https://www.digikey.com/en/products/result?keywords=315-93-104-41-003000) · [Mouser](https://www.mouser.com/c/?q=315-93-104-41-003000) · [AliExpress](https://www.aliexpress.com/w/wholesale-2.54mm-machined-female-header.html) |
| **Perfboard** *(if not using custom PCB)* | 1 | 2.54 mm pitch FR4 double-sided protoboard, cut to fit inside base cavity | Generic 2.54 mm FR4 perfboard | — | [DigiKey](https://www.digikey.com/en/products/result?keywords=2.54mm+prototype+board) · [Mouser](https://www.mouser.com/c/?q=2.54mm+prototype+board) · [AliExpress](https://www.aliexpress.com/w/wholesale-2.54mm-double-sided-perfboard.html) |

## Enclosure / 3D Printing

| Item | Qty | Spec / Notes |
|---|---:|---|
| **White PETG Filament** | ~15–25 g / candle | Used for `base.stl` / `base_39mm.stl` + swappable top (`flame.stl`, `star.stl`, or `tree.stl`). Translucent/white PLA also works for indoor use. |

## Wiring Pinout Summary (Matches `electronics/layout.png`)

| XIAO nRF52840 Pin | Zephyr GPIO | Function | Series Resistor |
|---|---|---|---|
| `3V3` | — | RGB LED Common Anode (`+`) | None |
| `D7` | `P1.12` | Red Cathode (active-low PWM) | 330 Ω |
| `D0` | `P0.02` | Green Cathode (active-low PWM) | 180 Ω |
| `D1` | `P0.03` | Blue Cathode (active-low PWM) | 150 Ω |
| `BAT+` *(bottom pad)* | — | LiPo Positive (JST-PH) | None |
| `BAT-` *(bottom pad)* | — | LiPo Negative (JST-PH) | None |
