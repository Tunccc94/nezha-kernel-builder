# Block E — Display & Touch (`nezha`)

| Punkt | Status | Details |
|---|---|---|
| **E1** | `display/refreshrate/set-refreshrate.sh` | Umschaltung `60`, `120`, `auto` (60–120 Hz) + `rollback` via Android-Settings (`peak_refresh_rate`/`min_refresh_rate`). Für Pro-App-Steuerung empfiehlt sich zusätzlich **AutoHz** oder ein Tasker/MacroDroid-Profil. |
| **E2** | Touch-Sampling | Kernel-Parameter auf dem Gerät prüfen (`/sys/class/touch` bzw. Xiaomi Touch-Treiber-Nodes). Nicht blind überschreiben, da Vendor-Treiber-abhängig. |
| **E3** | DC-Dimming / Anti-Flicker | Prüfen, ob das `qcom,dsi`-Panel einen nativen `dimlayer_hbm`-Node exportiert. Falls nicht: Userland-Alternative (Dimming-Overlay / Extra Dim in Android 16). |
| **E4** | Boot-Animation (`display/boot/`) | Über KernelSU-Systemless-Modul (`/system/media/bootanimation.zip`) ohne System-Partition-Eingriff ein- und ausschaltbar. |
