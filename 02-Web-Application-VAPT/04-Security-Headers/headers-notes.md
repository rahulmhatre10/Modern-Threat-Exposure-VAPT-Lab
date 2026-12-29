# WEB-002 — Security Headers & CORS (Hardening Observation)
* Present on `GET /`: `X-Content-Type-Options: nosniff`, `X-Frame-Options: SAMEORIGIN`, `Permissions-Policy: payment=(self)`
* Gaps: `Access-Control-Allow-Origin: *` (31 ZAP instances), missing `CSP` (2) and `HSTS` (HTTPS only); `/socket.io/` lacked `X-Frame-Options` (1) and `X-Content-Type-Options` (3).
* Treated as **Informational hardening observation** (no forced CVSS; avoids prohibited `CWE-16` and discouraged `CWE-693`).
* Evidence: `01-Reconnaissance/01-recon-curl.png` & `03-OWASP-ZAP/2026-12-20-ZAP-Report-Sanitized.html`.
