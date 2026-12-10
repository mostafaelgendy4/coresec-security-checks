#!/usr/bin/env bash
# Days left on the certificate a host actually serves.
# Web version with the issuer, chain and redirect check:
# https://coresec.io/tools/ssl-certificate-expiry-monitor
#
# usage: ./cert-expiry.sh example.com
set -euo pipefail

host="${1:?usage: cert-expiry.sh hostname}"
end=$(echo | openssl s_client -servername "$host" -connect "$host:443" 2>/dev/null \
  | openssl x509 -noout -enddate | cut -d= -f2)

# GNU date; on macOS use: date -j -f "%b %d %T %Y %Z" "$end" +%s
end_epoch=$(date -d "$end" +%s)
days=$(( (end_epoch - $(date +%s)) / 86400 ))

echo "$host expires $end ($days days left)"
[ "$days" -lt 30 ] && echo "WARN: renewing in under 30 days, check that automation still runs"
exit 0
