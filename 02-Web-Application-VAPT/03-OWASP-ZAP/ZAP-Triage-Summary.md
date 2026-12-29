# OWASP ZAP Passive Scan Triage Summary (ZAP 2.13.0)

* **Source Report:** `2026-12-20-ZAP-Report-Sanitized.html` (generated Sun 20 Dec 2026, 17:31:13)
* **Target Site:** `http://192.168.0.1:3000`
* **Raw Alert Totals:** 9 alert types | 62 total instances (0 High, 4 Medium, 3 Low, 2 Informational)

| # | Alert Type | ZAP Risk | Confidence | Instances | ZAP CWE / WASC | Triage Verdict | Register Action |
| :---: | :--- | :---: | :---: | :---: | :--- | :--- | :--- |
| 1 | CSP Header Not Set | Medium | High | 2 | CWE-693 / WASC-15 | Valid hardening gap (dup) | Merged into `WEB-002` (avoid `CWE-693`) |
| 2 | Cross-Domain Misconfiguration (`*`) | Medium | Medium | 31 | CWE-264 / WASC-14 | Valid hardening gap (dup) | Merged into `WEB-002` |
| 3 | Missing Anti-clickjacking Header | Medium | Medium | 1 | CWE-1021 / WASC-15 | Endpoint-specific (`/socket.io/`) | Noted under `WEB-002` (`/` has `SAMEORIGIN`) |
| 4 | Session ID in URL Rewrite (`sid=`) | Medium | Medium | 3 | CWE-200 / WASC-13 | False Positive / Low risk | Socket.IO polling ID, not login JWT |
| 5 | Private IP Disclosure (`192.168.99.100`) | Low | Medium | 1 | CWE-200 / WASC-13 | Valid minor disclosure | Added as **`WEB-006`** (Low obs.) |
| 6 | Timestamp Disclosure - Unix (`1969196030`) | Low | Low | 4 | CWE-200 / WASC-13 | Likely False Positive | Future config epoch (2032) — excluded |
| 7 | X-Content-Type-Options Missing | Low | Medium | 3 | CWE-693 / WASC-15 | Endpoint-specific (`/socket.io/`) | Noted under `WEB-002` (`/` has `nosniff`) |
| 8 | Suspicious Comments (`\bFROM\b`) | Info | Low | 16 | CWE-200 / WASC-13 | False Positive | Regex matched JS ES-module `from` |
| 9 | Modern Web Application | Info | Medium | 1 | N/A | Informational fingerprint | Not a vulnerability — excluded |
