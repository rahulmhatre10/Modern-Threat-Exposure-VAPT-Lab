# Methodology, Frameworks & Tool Versions

* **Web Application VAPT:** OWASP Web Security Testing Guide (WSTG) — `curl`, Burp Suite Community `v2023.7.3`, OWASP ZAP `v2.13.0` (passive scan + manual triage).
* **API Security Testing:** OWASP API Security Top 10 (2023) — Postman + MailHog email sink (`:8025`) against OWASP crAPI `v1.1.5`.
* **Network Assessment:** Nmap `7.94` (`-sn`, `-sT -Pn`, `-sV`), PowerShell (`Get-NetFirewallProfile`, `Get-NetTCPConnection`, `Get-Process`), Wireshark (`http.request`, `http.authorization`).
* **Risk Prioritization:** MITRE CWE `5.1` (avoiding `CWE-16` prohibited & `CWE-693` discouraged), FIRST CVSS `v3.1` Base Score, CVE (`cve.org`), CISA KEV catalog.
* **Reporting Discipline:** Only demonstrated evidence is confirmed; unverified/masked-token entries remain `Needs Verification` or `Inconclusive`; unpatched lab targets remain `Not Retested` (never falsely marked `Fixed`).
