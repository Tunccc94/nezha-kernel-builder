# J5 — LineageOS 24 Source-Build (`nezha`)

> **Machbarkeitsanalyse:** Ein vollständiger LineageOS-24-Source-Build benötigt ~350 GB freien Speicher, ~32 GB RAM (mit Swap) und das vollständige `device/xiaomi/nezha` + `vendor/xiaomi/nezha` Manifest. Dieses Verzeichnis enthält die vorbereiteten Commits/Fragmente (`device.mk.fragment`, `init.nezha.rc`) sowie den GitHub-Actions-Workflow `.github/workflows/build-rom.yml`.

## Enthaltene Änderungen
- `device.mk.fragment`: ZRAM/LMKD/Charge-Control Defaults
- `init.nezha.rc`: Boot-Scripts Integration
- `rom/sepolicy/nezha_custom.te`: Direkte SEPolicy-Integration
- `patches/`: Alle `.patch`-Dateien für Framework, Services & Signature-Spoofing
