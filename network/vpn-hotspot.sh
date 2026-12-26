#!/system/bin/sh
# network/vpn-hotspot.sh — Hotspot-Traffic durch VPN (tun0) routen
# NICHT ohne Bestätigung auf dem Gerät ausführen. Deinstallierbar via "disable".

set -eu

VPN_IF="tun0"
AP_IF="${2:-wlan1}"

check_root() {
  [ "$(id -u)" -eq 0 ] || { echo "[FEHLER] Root-Rechte (su) erforderlich." >&2; exit 1; }
}

case "${1:-status}" in
  enable)
    check_root
    echo 1 > /proc/sys/net/ipv4/ip_forward
    iptables -t nat -C POSTROUTING -o "$VPN_IF" -j MASQUERADE 2>/dev/null || \
      iptables -t nat -A POSTROUTING -o "$VPN_IF" -j MASQUERADE
    iptables -C FORWARD -i "$AP_IF" -o "$VPN_IF" -j ACCEPT 2>/dev/null || \
      iptables -A FORWARD -i "$AP_IF" -o "$VPN_IF" -j ACCEPT
    iptables -C FORWARD -i "$VPN_IF" -o "$AP_IF" -m state --state RELATED,ESTABLISHED -j ACCEPT 2>/dev/null || \
      iptables -A FORWARD -i "$VPN_IF" -o "$AP_IF" -m state --state RELATED,ESTABLISHED -j ACCEPT
    echo "[OK] Hotspot ($AP_IF) -> VPN ($VPN_IF) Forwarding aktiv."
    ;;
  disable)
    check_root
    iptables -t nat -D POSTROUTING -o "$VPN_IF" -j MASQUERADE 2>/dev/null || true
    iptables -D FORWARD -i "$AP_IF" -o "$VPN_IF" -j ACCEPT 2>/dev/null || true
    iptables -D FORWARD -i "$VPN_IF" -o "$AP_IF" -m state --state RELATED,ESTABLISHED -j ACCEPT 2>/dev/null || true
    echo "[OK] VPN-Hotspot-Regeln entfernt."
    ;;
  status)
    echo "ip_forward: $(cat /proc/sys/net/ipv4/ip_forward 2>/dev/null || echo n/a)"
    echo "Interfaces: $(ip -br addr 2>/dev/null | grep -E 'wlan|tun|wg' || true)"
    ;;
  *)
    echo "Verwendung: sh vpn-hotspot.sh <status|enable [ap_if]|disable [ap_if]>"
    exit 1
    ;;
esac
