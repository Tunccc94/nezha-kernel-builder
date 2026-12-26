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
| **B** | RAM / Speicher | **Implementiert (lokal)** | Scripts & Doku angelegt, noch nicht am Gerät ausgeführt |
| **C** | Kernel-Module | Offen | – |
| **D** | Kernel-Tuning | Offen | – |
| **E** | LineageOS-Erweiterungen | Offen | – |
| **F** | Plugins / Registry | Offen | – |

---

## Block B — RAM / Speicher (vollständig implementiert)

| Punkt | Datei | Inhalt | Rollback |
|---|---|---|---|
| **B1** | `ram/zram-setup.sh` | ZRAM-Setup (50/75/100 %), Algorithmen (`lz4`/`lz4hc`/`zstd`), Swappiness-Profile (`performance`/`balanced`/`battery`), `benchmark` & `status` | `sh ram/zram-setup.sh rollback` |
| **B2** | `ram/ZSWAP_VS_ZRAM.md` | Entscheidungsmatrix für `nezha`: **ZRAM** gewählt, **ZSWAP** dokumentiert deaktiviert | n/a |
| **B3** | `ram/lmkd-tuning/` | `aggressive.props`, `standard.props`, `relaxed.props` + `apply-lmkd.sh` | `sh ram/lmkd-tuning/apply-lmkd.sh rollback` |
| **B4** | `ram/ksm-test.sh` | Prüft `/sys/kernel/mm/ksm`, aktiviert/deaktiviert KSM und misst vorher/nachher | `sh ram/ksm-test.sh disable` |
| **B5** | `ram/monitor.sh` | Loggt `MemTotal`, `MemAvailable`, `SwapTotal`, `SwapFree`, `oom_kill`, `lmkd` in CSV + wöchentlicher Report | Log-Ordner `/data/local/tmp/nezha-ram-logs/` löschen |

> **Regel:** Alle Scripts werden erst nach expliziter Bestätigung auf dem Gerät ausgeführt.
