# Remediation Plan — Modern Threat Exposure & VAPT Lab

## 1. Web Application Remediation

| Finding | Recommended Remediation | Current Status |
| :--- | :--- | :--- |
| WEB-001 — IDOR | Enforce server-side ownership checks for every requested basket or object. | Open / Not Retested |
| WEB-002 — Security Headers/CORS | Restrict CORS to trusted origins and configure appropriate security headers. | Open / Not Retested |
| WEB-003A — SQL Injection | Use parameterized SQL queries and strict server-side input validation. | Inconclusive |
| WEB-003B — DOM XSS | Use safe DOM APIs, output encoding and appropriate sanitization. | Open / Not Retested |
| WEB-004 — Session Management | Use HTTPS, secure session handling and server-side token invalidation. | Needs Verification |
| WEB-006 — Private IP Disclosure | Remove unnecessary internal network details from public application responses. | Open / Not Retested |

## 2. API Security Remediation

| Finding | Recommended Remediation | Current Status |
| :--- | :--- | :--- |
| API-001 — Authentication | Invalidate sessions or tokens on logout using an appropriate server-side mechanism. | Needs Verification |
| API-002 — BOLA | Verify that every requested object belongs to the authenticated user. | Needs Verification |
| API-003 — BFLA | Enforce server-side role-based authorization for administrative functions. | Needs Verification |
| API-004A — Excessive Data Exposure | Return only the fields required by the requesting user. | Needs Verification |
| API-004B — Mass Assignment | Use strict input allowlists and perform sensitive calculations server-side. | Open / Not Retested |
| API-005 — Resource Consumption | Apply rate limits and enforce safe request and pagination limits. | Needs Verification |

## 3. Network Remediation

| Finding | Recommended Remediation | Current Status |
| :--- | :--- | :--- |
| NET-001 — Exposed Services | Restrict unnecessary RPC, NetBIOS and SMB access using firewall rules. | Open (FW Active) |
| NET-002 — Cleartext HTTP | Enforce HTTPS/TLS for sensitive communications and protect session credentials in transit. | Open / Not Retested |

## 4. Retesting Policy

A finding will only be marked **Fixed** after:
1. A remediation has actually been applied.
2. The original test has been repeated.
3. The result demonstrates that the weakness is no longer reproducible.
4. Supporting retest evidence has been saved.

Where no remediation was applied, the finding will remain **Open**, **Not Retested**, **Needs Verification** or **Inconclusive**, as appropriate.
