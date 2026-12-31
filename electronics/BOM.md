# Bill of Materials (BOM) — RGB Candle

Orderable parts list for building one RGB Candle (per-unit quantities). Where the original European/regional parts (OptoSupply LEDs, Akyga LiPo) are hard to source globally, standard globally-stocked equivalents are included.

> [!CAUTION]
> **LiPo Polarity Warning:** JST-PH 2.0 mm battery wire polarity is **not standardized** across LiPo vendors. Always verify Red (`+`) and Black (`-`) match `BAT+` and `BAT-` on the XIAO nRF52840 before plugging in the battery.

> [!IMPORTANT]
> **LED Type:** The RGB LED **must be Common Anode (CA)** — the common pin connects to `3V3` and the nRF52840 sinks current active-low (`NRF_DRIVE_H0S1`, `inverted: true`). If Green and Blue are swapped on your chosen LED, toggle the **Swap Green and Blue** switch in firmware/Home Assistant.

## Electronics BOM (Per Candle)

| Item | Qty | Spec / Notes | Primary MPN | Global Equivalent MPN(s) | Supplier Links |
|---|---:|---|---|---|---|
| **MCU** | 1 | Seeed Studio XIAO nRF52840 (non-Sense recommended for lowest idle power; 21 × 17.5 mm) | `102010448` | — | [Octopart](https://octopart.com/search?q=102010448) · [DigiKey](https://www.digikey.com/en/products/result?keywords=102010448) · [Mouser](https://www.mouser.com/c/?q=102010448) · [Seeed](https://www.seeedstudio.com/Seeed-XIAO-BLE-nRF52840-p-5201.html) · [AliExpress](https://www.aliexpress.com/w/wholesale-xiao-nrf52840.html) |
| **RGB LED (Common Anode)** | 1 | 5 mm THT, 4-pin, **Common Anode**, diffused/milky lens preferred (water-clear also works inside white PETG top) | `OSTAMA51A5A` (or `OSTBEA5MC2B`, `OSTAPA57E1A`) | Kingbright `WP154A4SUREQBFZGC` or `WP154A4SEJ3VBDZGC/CA` | [Octopart (OST)](https://octopart.com/search?q=OSTAMA51A5A) · [Octopart (Kingbright)](https://octopart.com/search?q=WP154A4SEJ3VBDZGC%2FCA) · [DigiKey](https://www.digikey.com/en/products/result?keywords=WP154A4SEJ3VBDZGC) · [Mouser](https://www.mouser.com/c/?q=WP154A4SEJ3VBDZGC) · [AliExpress](https://www.aliexpress.com/w/wholesale-5mm-rgb-led-common-anode-diffused.html) |
| **Resistor — Red (`D7` / `P1.12`)** | 1 | 330 Ω, 1/4 W (or 1/8 W), ±1% or ±5%, axial THT *(adjust for your LED's $V_f$ at 3.3 V; keep pin sink current ≤ 15 mA)* | `CF14JT330R` | `CFR-25JT-52-330R`, `RNMF14FTC330R` | [Octopart](https://octopart.com/search?q=CF14JT330R) · [DigiKey](https://www.digikey.com/en/products/result?keywords=CF14JT330R) · [Mouser](https://www.mouser.com/c/?q=CFR-25JT-52-330R) |
| **Resistor — Green (`D0` / `P0.02`)** | 1 | 180 Ω, 1/4 W (or 1/8 W), ±1% or ±5%, axial THT | `CF14JT180R` | `CFR-25JT-52-180R`, `RNMF14FTC180R` | [Octopart](https://octopart.com/search?q=CF14JT180R) · [DigiKey](https://www.digikey.com/en/products/result?keywords=CF14JT180R) · [Mouser](https://www.mouser.com/c/?q=CFR-25JT-52-180R) |
| **Resistor — Blue (`D1` / `P0.03`)** | 1 | 150 Ω, 1/4 W (or 1/8 W), ±1% or ±5%, axial THT | `CF14JT150R` | `CFR-25JT-52-150R`, `RNMF14FTC150R` | [Octopart](https://octopart.com/search?q=CF14JT150R) · [DigiKey](https://www.digikey.com/en/products/result?keywords=CF14JT150R) · [Mouser](https://www.mouser.com/c/?q=CFR-25JT-52-150R) |
| **LiPo Battery** | 1 | 3.7 V, 250 mAh, 601730 pouch (6.0 × 17 × 30 mm) w/ PCM & JST-PH 2.0 mm 2-pin plug | Akyga `LP601730` | Any `601730` 250 mAh 3.7 V LiPo w/ JST-PH 2.0 mm | [Octopart](https://octopart.com/search?q=LP601730) · [AliExpress](https://www.aliexpress.com/w/wholesale-601730-lipo-battery-jst-ph.html) |
| **Battery Connector** | 1 | JST-PH 2.0 mm pitch, 2-pin THT male header (straight `B2B` or right-angle `S2B` depending on layout) | `B2B-PH-K-S(LF)(SN)` (straight) | `S2B-PH-K-S(LF)(SN)` (right-angle) | [Octopart](https://octopart.com/search?q=B2B-PH-K-S) · [DigiKey](https://www.digikey.com/en/products/result?keywords=B2B-PH-K-S) · [Mouser](https://www.mouser.com/c/?q=B2B-PH-K-S) · [AliExpress](https://www.aliexpress.com/w/wholesale-jst-ph-2.0-2-pin-header.html) |
| **LED Socket (Optional)** | 1 | 4-pin (or cut-to-length) 2.54 mm machined-pin female header for swappable LEDs | Generic 2.54 mm machined female strip | Mill-Max `315-93-104-41-003000` | [Octopart](https://octopart.com/search?q=315-93-104-41-003000) · [AliExpress](https://www.aliexpress.com/w/wholesale-2.54mm-machined-female-header.html) |
| **Perfboard** *(until custom PCB)* | 1 | 2.54 mm pitch FR4 double-sided protoboard, cut to fit inside 31–39 mm ID cavity of `base.stl` | Generic 2.54 mm FR4 perfboard | — | [AliExpress](https://www.aliexpress.com/w/wholesale-2.54mm-double-sided-perfboard.html) |

## Enclosure / 3D Printing

| Item | Qty | Spec / Notes |
|---|---:|---|
| **White PETG Filament** | ~15–25 g / candle | Used for `base.stl` + swappable top (`flame.stl`, `star.stl`, or `tree.stl`). Translucent/white PLA also works for indoor use. |

## Wiring Pinout Summary (Matches `electronics/layout.png`)

| XIAO nRF52840 Pin | Zephyr GPIO | Function | Series Resistor |
|---|---|---|---|
| `3V3` | — | RGB LED Common Anode (`+`) | None |
| `D7` | `P1.12` | Red Cathode (active-low PWM) | 330 Ω |
| `D0` | `P0.02` | Green Cathode (active-low PWM) | 180 Ω |
| `D1` | `P0.03` | Blue Cathode (active-low PWM) | 150 Ω |
| `BAT+` *(bottom pad)* | — | LiPo Positive (JST-PH) | None |
| `BAT-` *(bottom pad)* | — | LiPo Negative (JST-PH) | None |
