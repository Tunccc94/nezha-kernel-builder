# Block I — Privacy & Härtung (`nezha`)

| Punkt | Status | Details |
|---|---|---|
| **I1** | **AFWall+** | `iptables`-Firewall mit Default-Deny-Profil (nur Whitelist-Apps bekommen WLAN/Mobilfunk). |
| **I2** | **Shelter (Work Profile)** | Isoliert Banking-/Tracker-Apps in einem separaten Android-Arbeitsprofil (kostenlos via F-Droid). |
| **I3** | **XPrivacyLua (LSPosed)** | Spooft Standort, Kontakte und Geräte-IDs für Tracker-Apps. |
| **I4** | **Scoped Storage Isolation** | Über AppOps / Storage Isolation strikt pro App einschränkbar. |
| **I5** | `privacy/usblock.sh` | USB-Daten-Sperre (`lock` / `unlock` / `status`) als Juice-Jacking-Schutz. |
| **I6** | `privacy/backup/backup-partitions.sh` | Sichert `boot`, `init_boot`, `dtbo` und `vendor_boot` des aktiven Slots nach `/data/local/tmp/nezha-backups/YYYYMMDD-HHMM/`. |

## Bootloop-Rollback (Fastboot)
```powershell
fastboot flash init_boot_a init_boot.img
fastboot flash boot_a boot.img
fastboot reboot
```
*(Originale `rom-20261224`-Backups liegen lokal unter `AppData\Local\LOS Xiaomi 17 Ultra Flasher\downloads\rom-20261224\`.)*
