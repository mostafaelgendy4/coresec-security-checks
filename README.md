# coresec-security-checks

Three one-file checks for the things a passive website scan looks at: the certificate a server actually serves, the security headers it actually sends, and the database ports that answer from the internet. Each one prints what it finds and nothing else.

Every check has a browser version at [CoreSec.io](https://coresec.io/tools) that runs the same test and keeps the result, including the issuer, the certificate chain, header drift between subpages and a PDF report.

## The scripts

| File | What it prints | Browser version |
| --- | --- | --- |
| `cert-expiry.sh host` | The expiry date the host serves and the days left | [SSL expiry checker](https://coresec.io/tools/ssl-certificate-expiry-monitor) |
| `security-headers.sh url` | PASS or MISS for the six headers that carry most of the protection | [HTTP security headers checker](https://coresec.io/tools/http-security-headers) |
| `open-ports.py host` | Whether the usual database and admin ports answer a TCP connection | [Open port checker](https://coresec.io/tools/server-open-ports) |

## Requirements

bash, curl and openssl for the two shell scripts; the Python script needs Python 3 and nothing else. Each file is short enough to read before you run it.

## Notes

- These are connect checks and header reads. They do not log in, exploit anything or change state.
- Only scan hosts you own or are authorized to test.
- A missing header or a silent port is a starting point, not a verdict: a CDN can add or strip headers, and a firewall that drops traffic looks the same as a closed port.
- `cert-expiry.sh` uses GNU `date`; the comment in the script has the macOS form.

## More from the same scanner

- All 46 checks: https://coresec.io/tools
- Guides: https://coresec.io/guides
- Blog: https://coresec.io/blog
- Site: https://coresec.io

No warranty. Use at your own risk.
