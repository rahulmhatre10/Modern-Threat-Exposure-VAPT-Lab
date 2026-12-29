# Web Application VAPT Test Cases (Synced to Master Excel)
- [x] **WEB-001 — IDOR:** Account B accessed Account A's `/rest/basket/6` (`200 OK`). Status: **Open** (`4.3 Medium*`).
- [x] **WEB-002 — Headers/CORS:** Hardening observation merging 4 ZAP alerts. Status: **Open** (`Informational`).
- [ ] **WEB-003A — SQL Injection:** Kept **Inconclusive** (no conclusive SQL-specific proof).
- [x] **WEB-003B — DOM XSS:** Confirmed via `<iframe src="javascript:alert('XSS')">`. Status: **Open** (`6.1 Medium*`).
- [ ] **WEB-004 — Session Management:** Frame 81 confirmed `CWE-1004`; post-logout replay still **Needs Verification**.
- [x] **WEB-006 — Private IP Disclosure (ZAP):** `192.168.99.100` in config JSON. Status: **Open** (`Low Obs.`).
- [x] **OWASP ZAP Passive Scan:** Triaged 9 alert types / 62 instances in `ZAP-Triage-Summary.md`.
