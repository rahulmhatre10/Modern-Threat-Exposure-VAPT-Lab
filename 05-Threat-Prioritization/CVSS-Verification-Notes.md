# CVSS v3.1 & CWE Verification Notes

* **Source of truth:** `Modern-Threat-Exposure-VAPT-Final-Complete.xlsx`
* **Provisional scored entries (4 — Appendix A math verified):**
  1. `WEB-001` (`CWE-639`): `4.3 (Medium)` — `CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N` (Exp `2.84`, Imp `1.41`)
  2. `WEB-003B` (`CWE-79`): `6.1 (Medium)` — `CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N` (Exp `2.84`, Imp `2.73`)
  3. `API-004B` (`CWE-915`): `6.5 (Medium)` — `CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:N` (Exp `2.84`, Imp `3.60`)
  4. `NET-002` (`CWE-319`): `6.5 (Medium)` — `CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N` (Exp `2.84`, Imp `3.60`; alt `AC:H` = `5.3`, alt `C:L` = `4.3`)
* **Unscored entries (10):** `WEB-002` (Info obs.), `NET-001` (Info hardening), `WEB-006` (Low obs.), `WEB-003A` (Inconclusive), and 6 `Needs Verification` (`WEB-004`, `API-001`, `API-002`, `API-003`, `API-004A`, `API-005`).
* **CVE & CISA KEV:** All 14 custom lab entries = `CVE: N/A` and `CISA KEV: No (N/A - no CVE)`.
* **MITRE CWE 5.1:** `CWE-16` (prohibited) and `CWE-693` (discouraged) are avoided across all mappings.
* **Calculator link:** https://www.first.org/cvss/calculator/3.1 — click each vector and save browser screenshots into `Notes/` before external submission.
