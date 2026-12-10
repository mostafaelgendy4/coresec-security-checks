#!/usr/bin/env bash
# Which security response headers the server actually sends.
# Web version that also crawls subpages to catch header drift:
# https://coresec.io/tools/http-security-headers
#
# usage: ./security-headers.sh https://example.com
set -uo pipefail

url="${1:?usage: security-headers.sh url}"
headers=$(curl -sS -o /dev/null -D - "$url" | tr -d '\r')

check() {
  if printf '%s\n' "$headers" | grep -qi "^$1:"; then
    echo "PASS  $1"
  else
    echo "MISS  $1"
  fi
}

check Strict-Transport-Security
check Content-Security-Policy
check X-Content-Type-Options
check X-Frame-Options
check Referrer-Policy
check Permissions-Policy

echo
echo "A CSP frame-ancestors directive covers clickjacking where X-Frame-Options is absent."
echo "Check a deep page, a static file and a 404 as well: a CDN or web server often sends"
echo "different headers than the application does."
