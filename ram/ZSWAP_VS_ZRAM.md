# ZSWAP vs. ZRAM – Entscheidungsmatrix für Xiaomi 17 Ultra (`nezha`)

**Kontext:** LineageOS `24.0-20261224-UNOFFICIAL-nezha`, Android 16, Kernel `6.12.92-android16-6-g7b4583c04045-4k`

## Vergleich

| Kriterium | ZRAM (aktiviert / empfohlen) | ZSWAP (dokumentiert deaktiviert) |
|---|---|---|
| **Backing-Store nötig?** | Nein (reines RAM-Blockgerät) | Ja (braucht echten Disk-Swap auf UFS) |
| **Flash-/UFS-Verschleiß** | Keiner (komplett im RAM) | Vorhanden bei Writeback auf Swapfile |
| **Android-Standard (GKI 6.12)** | Ja (`lmkd`, `MemTotal`, Android-Init) | Nein, in Android-Userland unüblich |
| **Latenz** | Sehr niedrig (direkte Kompression im RAM) | Niedrig bei Hit, hoch bei UFS-Writeback |
| **Kompressions-Algorithmen** | `lz4` (Standard), `zstd` (hohe Ratio), `lz4hc` | Abhängig von `zpool`/`zsmalloc` |
| **Kompressions-Offload** | CPU-basiert (Snapdragon-Kerne sehr schnell für `lz4`) | Ebenfalls CPU-basiert |

## Entscheidung für `nezha`
- **Gewählter Weg: ZRAM** (`ram/zram-setup.sh`).
- **Begründung:** Android GKI 6.12 ist auf ZRAM optimiert, es gibt keinen unnötigen UFS-Verschleiß, und `lz4` / `zstd` lassen sich ohne Kernel-Umbau direkt testen und per `rollback` zurücksetzen.
- **ZSWAP:** bleibt dokumentiert deaktiviert (`CONFIG_ZSWAP` nicht aktiv erzwungen), da ein echtes UFS-Swapfile auf Smartphones Nachteile bei Latenzen und Flash-Abnutzung hat.
