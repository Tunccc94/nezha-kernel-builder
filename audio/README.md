# Block G — Audio (`nezha`)

| Punkt | Status | Details |
|---|---|---|
| **G1** | **JamesDSP** | Aktiver als Viper4Android auf Android 16. Als KernelSU-Next-Modul (mit Rootless-/Zygisk-Unterstützung) installieren. Empfohlene Basis-Presets: *Musik (Warm/V-Shape)*, *Gaming (Spatial/Höhen)*, *Film (Dialog-Boost)*. |
| **G2** | **Dolby / Dirac** | **Machbarkeit:** Auf A16/LineageOS 24 nur sinnvoll, wenn passende `audio_effects.conf` + Vendor-HAL-Libs exakt zum ROM-Build gehören. Fremde Xiaomi-Dolby-Ports riskieren Audio-Server-Crashes (`audioserver`). |
| **G3** | **Hi-Res USB-DAC** | Für 192 kHz / 32-bit ohne AOSP-Resampling: **USB Audio Player PRO (UAPP)** oder HiBy Music im *Direct USB Mode* nutzen (umgeht Android-AudioFlinger ohne riskante HAL-Hacks). |
