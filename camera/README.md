# Block F — Kamera (`nezha`)

## Machbarkeit & Vergleich (LineageOS `24.0-20261224`, Android 16)

| Lösung | Kompatibilität A16 / LineageOS 24 | Bildqualität | Empfehlung |
|---|---|---|---|
| **Stock LineageOS-Kamera** | 100 % stabil | Gut (Basis) | **Zuerst testen** (Referenz) |
| **GCam (z. B. BigKaka / LMC)** | Sehr hoch (kein MIUI-Framework nötig) | Sehr gut mit passender XML | **Empfohlene Alltags-Lösung** |
| **ANXCamera / Leica-Camera-Enabler** | Unbestätigt (abhängig von Xiaomi-Framework/LSPosed) | Sehr hoch (falls stabil) | Erst nach Backup testen |
| **Pro-Apps (OpenCamera / MotionCam)** | Hoch (Camera2 API RAW) | RAW-Kontrolle | Ergänzung für Pro-Video/RAW |

## Empfohlene Reihenfolge
1. Stock-Kamera auf LineageOS `24.0-20261224` auf alle Linsen (Main / Ultra-Wide / Tele) testen.
2. GCam-APK installieren + XML für Aux-Kameras & Noise-Model einspielen (Backups in `camera/gcam/`).
3. Leica-Camera-Enabler **erst nach Partition-Backup** (`privacy/backup/`) testen.
