# Block J — LineageOS-Modifikationen (`nezha`)

| Punkt | Status | Details |
|---|---|---|
| **J1** | Features & RRO-Module | QuickSettings, Statusbar-Tuner, Advanced Reboot & Gesten über **RRO / LSPosed (Pixel Xpert)** — systemless & deinstallierbar. |
| **J2** | `rom/framework/apply-defaults.sh` | Setzt `0.5x` Animations-Skalen sicher via `settings put global` (+ `rollback`), ohne riskante binäre `framework.jar`-Patches. |
| **J3** | Overlays (`rom/overlays/`) | RRO-Overlays statt Framework-Eingriff (volle Rollback-Fähigkeit). |
| **J4** | Sepolicy (`rom/sepolicy/`) | Erst `dmesg | grep avc` / Audit auswerten, dann gezielte `allow`-Regeln statt global `permissive`. |
| **J5** | Source-Build (`rom/source-build/`) | Vollständiger LineageOS-24-Build erfordert ~300–400 GB Disk und `device/xiaomi/nezha` (derzeit noch unvollständiger Entwurf — daher nicht blind als ROM-Image bauen). |
| **J6** | `rom/debloat/debloat.sh` | Deaktiviert unkritische LineageOS-Apps via `pm disable-user` mit Restore-Liste (`/data/local/tmp/nezha-debloat-disabled.txt`). |
| **J7** | MicroG / Signature Spoofing | Optional per LSPosed (**FakeGApps**) oder Build-Flag im eigenen Source-Build. |
| **J8** | Dual-Apps | Über **Shelter / Island** (Android Work Profile) — sauber getrennt und jederzeit entfernbar. |
