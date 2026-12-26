# MASTER.md — Xiaomi 17 Ultra (`nezha`) Erweiterungs-Status

**Gerät:** Xiaomi 17 Ultra (`nezha`, `1cb1b37b`)  
**Basis:** LineageOS `24.0-20261224-UNOFFICIAL-nezha` (Android 16, Slot `a`, Bootloader unlocked)  
**Kernel:** `6.12.92-android16-6-g7b4583c04045-4k`  
**Repo:** `https://github.com/Tunccc94/nezha-kernel-builder`

---

## Gesamt-Status (Blöcke A–L)

| Block | Thema | Status | Pfad / Details |
|---|---|---|---|
| **A** | Kernel & Root (KernelSU-Next) | **Build fehlgeschlagen** (`51999884042`); BTF-Workaround wartet auf CI | `.github/workflows/build-nezha-kernel.yml` (KernelSU-Next `4c706b5` gepinnt, `pahole --skip_encoding_btf_vars`; geplante Releases aus) |
| **B** | RAM / Speicher | **Implementiert (lokal)** | `ram/` — ZRAM, ZSWAP-Matrix, LMKD-Profile, KSM-Test, Monitor |
| **C** | Akku & Charging | **Implementiert (lokal)** | `battery/` — Lade-Limit, Wattage-Limiter, Health & Wakelocks |
| **E** | Display & Touch | **Implementiert (lokal)** | `display/` — Refresh-Rate (60/120/auto), Touch/DC-Dimming/Boot-Doku |
| **F** | Kamera | **Implementiert (lokal)** | `camera/` — Vergleich Stock / GCam / Leica-Enabler |
| **G** | Audio | **Implementiert (lokal)** | `audio/` — JamesDSP, Dolby/Dirac-Machbarkeit, Hi-Res USB-DAC |
| **H** | Netzwerk | **Implementiert (lokal)** | `network/` — WiFi 7/6 GHz, `vpn-hotspot.sh`, AdAway, Private DNS |
| **I** | Privacy & Härtung | **Implementiert (lokal)** | `privacy/` — AFWall+, Shelter, XPrivacyLua, `usblock.sh`, `backup-partitions.sh` |
| **J** | LineageOS-Modifikationen | **Implementiert (lokal)** | `rom/` — `debloat.sh`, `apply-defaults.sh` (0.5x), RRO/MicroG/DualApps-Doku |
| **K** | Linux & Power-User | **Implementiert (lokal)** | `linux/README.md` — NetHunter, Termux:X11, eBPF, Automation |
| **L** | Plugin-Manager & Finalisierung | **Implementiert (lokal)** | `plugins/registry.json`, `update-check.yml`, `scripts/install-all.ps1`, `scripts/doctor.sh` |

---

## Installationsreihenfolge (erst nach erfolgreichem neuem CI-Build)
1. **Backup:** Vor einem Flash gerätespezifische Originale (`boot`, `init_boot`, `dtbo`, `vendor_boot`) und den aktiven Slot verifizieren; Sicherungen auf den PC ziehen und prüfen. Vorhandensein/Integrität ist durch das Repository nicht bestätigt.
2. **KernelSU-Next:** Erst nach Prüfung von Gerät, Slot und Rollback-Pfad ein passendes `AnyKernel3`-ZIP flashen → Reboot → `scripts/doctor.sh` prüfen.
3. **Module:** Mount-Backend → `ReZygisk` → `PlayIntegrityFork` → `Tricky-Store` → `HMA-OSS-ZYGISK`.
4. **Toolkit-Scripts:** `pwsh scripts/install-all.ps1 -Mode push-scripts` → gewünschte Scripts einzeln ausführen.

## Komplett-Rollback (Bootloop / Slot-Mismatch)
```powershell
fastboot flash init_boot_a init_boot.img
fastboot flash boot_a boot.img
fastboot reboot
```
