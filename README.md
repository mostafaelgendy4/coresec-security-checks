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

## The same scan as a JSON API

CoreSec.io runs the same passive engine behind a JSON API: you send a domain you own or are authorized to test and get the report back, including every finding the site shows. A key is created under Settings, API keys, in the CoreSec.io account and sent on each request as a Bearer token.

| Request | What it does |
| --- | --- |
| `POST /api/v1/scans` | Run a scan. Body `{"target":"example.com"}`. Returns the full report. |
| `GET /api/v1/scans/:id` | Fetch the report of one of your own scans. |
| `GET /api/v1/scans/:id/pdf` | The executive PDF of one of your own scans. |
| `GET /api/v1/me` | Your limits and the scans you have used today. |

```bash
curl -X POST https://coresec.io/api/v1/scans \
  -H "Authorization: Bearer csk_your_key" \
  -H "Content-Type: application/json" \
  -d '{"target":"example.com"}'
```

The response is the report object plus a `quota` object with the plan, the period, the monthly cap and how many scans the key has used today. Abridged to one finding:

```json
{
  "id": "ca73ab0d-71ed-470b-b4b1-aa6610284378",
  "domain": "coresec.io",
  "url": "https://coresec.io/",
  "score": 94,
  "grade": "A",
  "createdAt": "2026-12-12T16:26:59.178Z",
  "findings": [
    {
      "id": "domain-transfer-lock-missing",
      "category": "dns",
      "severity": "low",
      "title": "Domain Transfer Lock Not Detected",
      "evidence": "statuses: active"
    }
  ]
}
```

Errors are stable, so a script can tell a missing key apart from a scan that failed: `401` with code `INVALID_API_KEY` for a missing or revoked key, `429` with `Retry-After` when a limit is reached, `503` with code `BUSY` when the scanner is full (nothing is used and nothing is queued), `403` when the account does not include API access, `400` for an invalid or blocked target. Full reference: <https://coresec.io/api>

## The same scan from an AI assistant (MCP)

The same key opens an MCP server at `https://coresec.io/mcp`, so an assistant that supports MCP can run a scan, read the findings and re-scan after a change without any extra setup. Point the client at that URL and send the key as `Authorization: Bearer csk_...`. MCP calls count toward the same request limits, because each one calls the API for you.

## More from the same scanner

- All 46 checks: https://coresec.io/tools
- Guides: https://coresec.io/guides
- Blog: https://coresec.io/blog
- Site: https://coresec.io

No warranty. Use at your own risk.
