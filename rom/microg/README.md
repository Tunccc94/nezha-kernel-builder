# J7 — MicroG & Signature Spoofing (`nezha`)

Zwei unterstützte Wege, beide vollständig umkehrbar:
1. **Vorhandene ROM (Magisk + LSPosed):** Modul **FakeGApps** in LSPosed aktivieren (systemless, kein ROM-Eingriff).
2. **Source-Build (`rom/source-build/`):** `patches/0003-microg-signature-spoofing.patch` anwenden oder `build-rom.yml` mit `microg_spoofing=true` starten.
