# WEB-003A & WEB-003B — Input Validation (Synced)
* **WEB-003B (DOM XSS — Open / Confirmed):** `<iframe src="javascript:alert('XSS')">` executed JS alert; `test123` rendered safely. Provisional CVSS 3.1: `6.1 (Medium)` — `CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N` (`CWE-79`).
* **WEB-003A (SQLi — Inconclusive / Unscored):** `?q=apple` -> `200 OK`; empty `?q=` w/ `If-None-Match` -> `304 Not Modified`. Candidate `CWE-89` held unscored pending conclusive SQL-specific proof. (Cited `202118.png` missing from ZIP.)
