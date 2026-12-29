# Web Application VAPT Report — OWASP Juice Shop (Synced & Sanitized)
* **Target:** `http://192.168.131.1:3000` (local isolated lab)
* **Tools:** Burp Suite Community v2023.7.3, OWASP ZAP v2.13.0, Browser, curl

| ID | Finding | CWE | Provisional CVSS 3.1* | Status |
| :--- | :--- | :--- | :--- | :--- |
| WEB-001 | Broken Access Control (IDOR) | `CWE-639` | `4.3` (Medium) | **Open** |
| WEB-002 | Security Headers & CORS | Config Obs. | `N/A` (Info) | **Open** |
| WEB-003A | SQL Injection (Search) | `CWE-89` (Cand.) | `N/A` (Inconclusive) | **Inconclusive** |
| WEB-003B | DOM-based XSS | `CWE-79` | `6.1` (Medium) | **Open** |
| WEB-004 | Session Management / Cookie | `CWE-1004` (`CWE-613` cand.) | `N/A` (Needs Verif.) | **Needs Verification** |
| WEB-006 | Private IP Disclosure (ZAP) | `CWE-200` | `N/A` (Low Obs.) | **Open** |

*See `06-Reports/Technical-VAPT-Report.pdf` and `05-Threat-Prioritization/Modern-Threat-Exposure-VAPT-Final-Complete.xlsx` for full details.*
