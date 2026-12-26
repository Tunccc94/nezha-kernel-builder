# MASTER.md — Xiaomi 17 Ultra (`nezha`) Erweiterungs-Status

**Gerät:** Xiaomi 17 Ultra (`nezha`, `1cb1b37b`)  
**Basis:** LineageOS `24.0-20261224-UNOFFICIAL-nezha` (Android 16, Slot `a`, Bootloader unlocked)  
**Kernel:** `6.12.92-android16-6-g7b4583c04045-4k`  
**Repo:** `https://github.com/Tunccc94/nezha-kernel-builder`

---

## Block-Übersicht

| Block | Thema | Status | Details |
|---|---|---|---|
| **A** | Kernel & Root (KernelSU-Next) | In Arbeit (Cloud-Build `51999884042`) | Fixes: `libdw-dev` (`de09a55`), `uapi/app_profile.h` (`74e3ba8`) |
| **B** | RAM / Speicher | **Implementiert (lokal)** | `ram/` — ZRAM, ZSWAP-Matrix, LMKD-Profile, KSM-Test, Monitor |
| **C** | Akku & Charging | **Implementiert (lokal)** | `battery/` — Lade-Limit, Wattage-Limiter, Health & Wakelocks |
| **E** | Display & Touch | **Implementiert (lokal)** | `display/` — Refresh-Rate (60/120/auto), Touch/DC-Dimming/Boot-Doku |
| **F** | Kamera | **Implementiert (lokal)** | `camera/` — Vergleich & Empfehlung (Stock / GCam / Leica-Enabler) |
| **G** | Audio | **Implementiert (lokal)** | `audio/` — JamesDSP, Dolby/Dirac-Machbarkeit, Hi-Res USB-DAC |
| **H** | Netzwerk | **Implementiert (lokal)** | `network/` — WiFi 7/6 GHz, `vpn-hotspot.sh`, AdAway, Private DNS |
| **I** | Privacy & Härtung | **Implementiert (lokal)** | `privacy/` — AFWall+, Shelter, XPrivacyLua, `usblock.sh`, `backup-partitions.sh` |

---

## Sicherheitsregel
- Alle Scripts sind **deinstallierbar / revertierbar** (`rollback` / `disable` / `unlock`).
- **Nichts** wird ohne explizite Bestätigung auf dem Gerät ausgeführt.
- Kein Force-Push, keine Secrets im Repo.
