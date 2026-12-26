# Block H — Netzwerk (`nezha`)

| Punkt | Status | Details |
|---|---|---|
| **H1** | **WiFi 7 / 6 GHz & STA+AP** | Auf Android 16 / LineageOS 24 abhängig von RegDomain & `vendor` WiFi-Firmware. Vor Änderungen aktuelle Capabilities prüfen (`iw list` / `cmd wifi status`). |
| **H2** | `network/vpn-hotspot.sh` | Routet Hotspot-Clients (`wlan1`) über `tun0` mittels `iptables` + `MASQUERADE`. Komplett revertierbar via `disable`. |
| **H3** | **Adblock ohne VPN-Slot** | **AdAway** im *Root/Systemless-Hosts*-Modus (APK liegt bereits in `/sdcard/Download/AdAway-6.1.4-20241027.apk`). Blocklisten automatisch aktualisierbar. |
| **H4** | **Private DNS (DoT/DoQ)** | In LineageOS *Einstellungen → Netzwerk → Privates DNS* aktivieren (z. B. Quad9 `dns.quad9.net` oder NextDNS). |
