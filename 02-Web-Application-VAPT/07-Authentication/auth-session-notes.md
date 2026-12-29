# WEB-004 — Auth & Session Management (Needs Verification)
* Failed login returned `401` (verify response body in `01-login-error-message.png`).
* Login JSON returned JWT (no `Set-Cookie` on login itself).
* Untruncated pcapng **Frame 81** (`1,140/1,140 B`, ending `CRLFCRLF`) confirmed `Set-Cookie: token=[REDACTED]; Path=/` — `HttpOnly` absent (`CWE-1004`). `CWE-614` omitted (HTTP lab, not HTTPS).
* Post-logout replay of same JWT (`CWE-613` candidate) remains **unverified** (0 login/logout packets in Dec 22 capture). Status: **Needs Verification** (unscored).
