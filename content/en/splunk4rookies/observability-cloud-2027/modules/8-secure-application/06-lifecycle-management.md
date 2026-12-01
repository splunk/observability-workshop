---
title: 6. Vulnerability Lifecycle Management
weight: 6
---

## Vulnerability Status Lifecycle Management

Stakeholders can also review identified vulnerabilities and evaluate them against the organization's security risk policies. 

This allows them to feel comfortable qualifying whether to confirm vulnerabilities needing attention or to ignore those ranking as no-to-low risk based on the corporate risk matrix.

{{% exercise title="Update a vulnerability status" %}}

1. Navigate back to **APM → Application Security → Runtime Vulnerabilities**.
2. Review vulnerabilities against your organization's risk policies ie., risk assessment guidelines.
3. Select one vulnerability with **current status** of 'Detected' using the row checkmark.
4. Click **Update Status** and choose **Ignored** or **Confirmed**.
![Runtime Vulnerabilities list with a Detected vulnerability selected and the Update Status menu open](../images/06-lifecycle.webp)

{{% /exercise %}}

> *"This helps qualify noise and calibrated low-risk vulnerabilities versus confirmed work items that require attention - with audit-friendly state transitions."*

### Filter and Export for Collaboration

{{% exercise title="Filter and export healthy libraries" %}}

1. Open the **Status** dropdown and select **Not Vulnerable**.
2. Observe which libraries may show no known CVE data, which means that they are healthy relative to known and existing risk.
3. Select **Export** (or equivalent) to produce a shareable subset for a mock engineering or SecOps handoff.
![Library inventory filtered to Not Vulnerable status with the Export option highlighted](../images/06-export.webp)
{{% /exercise %}}
{{% notice title="Note" style="info" %}}
The risk profile changes as new vulnerabilities are discovered. So while some of the libraries in the application stack may have no known vulnerabilities at this time, the status may change. It is critical to have real-time active detection in place to track these shifts including **zero-day vulnerabilities** across all your active workloads.
{{% /notice %}}

### What you learned

- How organization's security risk assessment matrix can influence the governance of vulnerability queue debt.
- How export support cross-team collaboration without duplicating workflows.
