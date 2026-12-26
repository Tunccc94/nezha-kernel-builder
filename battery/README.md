# Block C — Akku & Charging (`nezha`)

| Punkt | Datei / Status | Beschreibung |
|---|---|---|
| **C1** | `battery/charge-limit.sh` | Scannt `/sys/class/power_supply` nach Lade-Limits; unterstützt **ACC (Advanced Charging Controller)** für 80/85/90 % + Rollback. |
| **C2** | Bypass-Charging | **Machbarkeit:** Vor Aktivierung auf dem Gerät prüfen, ob `input_suspend` oder `batt_slate_mode` unter `/sys/class/power_supply/` vorhanden ist. Ohne Hardware-PMIC-Unterstützung nur über ACC-Idle-Mode (`battery_idle`). |
| **C3** | `battery/charge-limit.sh wattage` | 3 Stufen: `night` (33W), `standard` (67W), `full` (thermisch geregelt). |
| **C4** | `battery/health.sh` | Loggt Zyklen, `charge_full` vs. `charge_full_design`, Wear-Level und Temperatur in CSV. |
| **C5** | `battery/health.sh wakelocks` | Liest Top-Wakelocks aus `dumpsys batterystats` aus. |
