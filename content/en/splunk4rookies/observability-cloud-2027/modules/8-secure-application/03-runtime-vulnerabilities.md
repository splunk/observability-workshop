---
title: 3. Runtime Vulnerabilities
weight: 3
---

## Why a Single Inventory View Matters

Standalone vulnerability scanners often report theoretical findings against code repositories or container images - not what is actually loaded in running JVMs, CLRs or services. Teams often rely on exported spreadsheets and cross-reference CMDB entries, and still lack critical insights into production exposure.

Splunk Secure Application solves for this by discovering vulnerabilities **at runtime**, correlated to deployed services with the same APM context teams use for performance troubleshooting. A consolidated risk inventory answers the question: *what is our application security risk exposure right now?*

### Accessing Vulnerabilities

{{% exercise title="Open the Runtime Vulnerabilities list" %}}

1. Navigate from the **Service map** → **Vulnerabilities Widget**.
2. Click on the **Runtime Vulnerabilities** label to open the Vulnerabilities detailed list.

![Service Map Vulnerabilities widget highlighting the Runtime Vulnerabilities link](../images/03a-runtime-vuln-lbl.webp)

{{% /exercise %}}

### Stakeholder Views

You will now see a list of vulnerabilities across the **`ad`** service with the following details.

    - **CVE ID** - Standard vulnerability identifier
    - **CVSS Score** - Theoretical vulnerability severity score 
    - **EPSS Score** - Threat-informed score
    - **Library** - vulnerable library identifier
    - **Status** - Triage states (e.g., Detected, Fixed, Ignored)
    - **Recommended Action** - Remediation option for resolving the identified vulnerability
![Runtime Vulnerabilities list showing CVE ID, CVSS Score, EPSS Score, Library, Status, and Recommended action](../images/03b-runtime-vuln-lst.webp)

> [!NOTE]
> From this view, you can also :-
> - View vulnerabilities on all services by clicking on the button to the right of the dropdown list.  
> - Search for a specific CVE if you have the CVE ID details 
> - Sort the list of vulnerabilities by **CVSS Score** or **EPSS Score** to review CVEs by severity.

### What you learned

- How to access the service-level runtime vulnerability inventory.
- How CVE, CVSS, status, and Threat Risk Score appear in one view.
- How contextualized runtime inventory reduces context switching versus standalone scanning tools.
