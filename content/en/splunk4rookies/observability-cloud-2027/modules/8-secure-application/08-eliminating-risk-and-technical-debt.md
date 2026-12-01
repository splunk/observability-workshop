---
title: 8. Eliminating Risk and Tech Debt
weight: 8
---

## Why Queue Hygiene Matters

Unmanaged vulnerability backlogs create risk, noise, stale detections, and unconfirmed work items.

Teams will often spend remediation capacity on some CVSS resolutions while long-tail legacy library sprawl accumulates tech debt.

> *"Having governance of vulnerability status transitions and org-wide library inventory turns an overwhelming list into an actionable, trackable queue - eliminating debt in the triage and resolution process."*

### Organization Level Library Inventory

{{% exercise title="Explore the Library Inventory" %}}

1. Navigate to **APM → Application Security → Libraries**.
![APM Application Security navigation highlighting the Libraries tab](../images/08-lib-inventory-sel.webp)
Here, we can see the comprehensive catalog of all packages deployed across all instrumented application environments.
2. We can also filter the inventory list by various categories:
- **Library Type** - will highlight the various application languages instrumented within your environment and can help in targeted triage and resolution approach.
![Library inventory filtered by Library Type](../images/08a-lib-inventory.webp)
- **CVSS Score** - will highlight only the libraries that match the selected severity.
![Library inventory filtered by CVSS Score](../images/08b-lib-inventory.webp)
- **Status** - will help stakeholders with risk assessment and triage level mapping.
![Library inventory filtered by Status](../images/08c-lib-inventory.webp)
{{% /exercise %}}

### Library Level Risk & Blast Radious Review
Let's now select one of the libraries to see what context is available and determine how many other vulnerabilities are associated with this library.
![Library details and all vulns](../images/08d-lib-inventory.webp)

We can see there are quite a large number of other vulnerabilities associated with this particular library. This significantly increases the risk profile for this library and may require immediate actioning.
![Library details with associated vulnerabilities](../images/08e-lib-inventory.webp)

In addition to the CVSS 3.0 score, we also have enhanced context from the CVSS 4.0 scoring. This provides increased granularity for Base metrics by enriching them with Threat and Environmental metric values specific to their use of the vulnerable system. This produces a score that provides a more comprehensive input to risk assessment.
![Library details CVSS4](../images/08f-lib-inventory.webp)

We also now know what hosts these services are deployed to. Critical host information will help us identify hot spots and determine the amount of effort that will be required to mitigate all affected hosts and track progress to ensure all deployed instances are updated.
![Library details and hosts](../images/08g-lib-inventory.webp)

> *"This gives you the complete picture of what is running in your environment, who owns it and the risk level. It is also a useful view of legacy or unused libraries that still exist within your codebase that may need to be retired."*

### What you learned

- How org-wide library inventory exposes security hygiene beyond a single CVE.
