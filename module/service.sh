#!/system/bin/sh
# Runs in late_start service mode.
# Redirects all plain DNS traffic (port 53) to the DNS server chosen during installation.
MODDIR=${0%/*}

[ -f "$MODDIR/dns.conf" ] || exit 0
. "$MODDIR/dns.conf"

# Wait until Android has finished booting, so netd does not interfere
# with our rules while it sets up its own.
i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ $i -lt 120 ]; do
  sleep 1
  i=$((i + 1))
done

# add_rule <iptables|ip6tables> <rule...>
# Inserts the rule once (no duplicates) and retries if xtables is locked.
add_rule() {
  local bin=$1 try=0
  shift
  while [ $try -lt 10 ]; do
    $bin -w -C "$@" 2>/dev/null && return 0
    $bin -w -I "$@" 2>/dev/null
    try=$((try + 1))
    sleep 1
  done
  log -t MagiskDNSServers "Could not add rule: $bin $*"
  return 1
}

# IPv4
for proto in udp tcp; do
  add_rule iptables OUTPUT -t nat -p $proto --dport 53 -j DNAT --to-destination "$DNS1:53"
done

# IPv6
# Many routers hand out IPv6 DNS servers and Android often asks those first.
if [ -n "$DNS6_1" ] && ip6tables -w -t nat -L OUTPUT >/dev/null 2>&1; then
  # The kernel supports NAT for IPv6: redirect like IPv4
  for proto in udp tcp; do
    add_rule ip6tables OUTPUT -t nat -p $proto --dport 53 -j DNAT --to-destination "[$DNS6_1]:53"
  done
elif [ ! -f "$MODDIR/allow_ipv6_dns" ]; then
  # No IPv6 NAT (many older kernels): block plain DNS over IPv6, so Android
  # falls back to IPv4 DNS, which is redirected above. Without this, IPv6 DNS
  # queries would bypass the chosen DNS server.
  # On IPv6-only networks this would break DNS; create the file
  # /data/adb/modules/MagiskDNSServers/allow_ipv6_dns to turn it off.
  for proto in udp tcp; do
    add_rule ip6tables OUTPUT -p $proto --dport 53 -j REJECT
  done
fi
