# WEB-001 — Broken Access Control / IDOR (Confirmed — Open)
* Account A (`UserId: 26`): `/rest/basket/6` | Account B (`UserId: 27`): `/rest/basket/7`
* Account B Bearer token requested `/rest/basket/6` -> `HTTP/1.1 200 OK` returning Account A's items (incl. Apple Juice).
* Provisional CVSS 3.1: `4.3 (Medium)` — `CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N` (`CWE-639`).
* Public copy action: blur JWT tokens inside local PNG copies before adding to GitHub.
