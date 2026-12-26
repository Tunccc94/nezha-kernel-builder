# J1 — LineageOS Feature-Pakete (Systemless Magisk ZIPs)

Wählbare, vollständig deinstallierbare Magisk-Module für `nezha` (LineageOS 24 / Android 16):

| Paket | Funktion | Mechanismus |
|---|---|---|
| `nezha-qs-tiles.zip` | Custom QuickSettings Tiles (5G/LTE, ZRAM, Charge-Limit) | RRO + TileService |
| `nezha-statusbar-tuner.zip` | Icon-Verstecken, Uhr-Position, Batterie-Stil | RRO (`SystemUI`) |
| `nezha-advanced-reboot.zip` | Recovery / Bootloader / SafeMode im Power-Menü | `config_enableAdvancedReboot` RRO |
| `nezha-inapp-gestures.zip` | Squeeze / Double-Tap auf `nezha`-Hardware-Buttons | Keylayout + RRO |
| `nezha-aosp-rro.zip` | Allgemeine AOSP-UI-Tweaks (systemless) | Runtime Resource Overlay |

## Build & Installation
```bash
sh rom/features/build-feature-zips.sh
# Erzeugte ZIPs in rom/features/out/ per Magisk Manager flashen
```
## Deinstallation
Im Magisk Manager Modul deaktivieren/entfernen → Reboot.
