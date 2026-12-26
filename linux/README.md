# Block K — Linux & Power-User (`nezha`)

| Punkt | Status | Details |
|---|---|---|
| **K1** | **Kali NetHunter (Rootless/Chroot)** | Über Termux/NetHunter-App installierbar. WiFi-Injection erfordert externe USB-Adapter mit passenden Kernel-Treibern (`mac80211`/ath9k/rtl88xx). |
| **K2** | **Termux:X11 + XFCE** | Termux + `Termux:X11` APK, `pkg install x11-repo xfce4`, Audio via PulseAudio (`pulseaudio --start --load="module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1"`). |
| **K3** | **eBPF / BCC (Kernel 6.12)** | Kernel-Support prüfen über `/sys/kernel/btf/vmlinux` & `CONFIG_BPF_SYSCALL=y`. |
| **K4** | **Automation (Tasker / MacroDroid)** | Empfohlene Profile: *WLAN-Heim → Lade-Limit 80 %*, *Game → 120 Hz + DND*, *Nacht → Battery + USB-Lock*, *Sonntag → `backup-partitions.sh`*. |
