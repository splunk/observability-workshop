---
title: 6. Investigating Attacks
weight: 6
---

## Why Runtime Attacks Change the Conversation

Periodic scanning only tells you *what could be wrong* at a given point in time.

Splunk's Runtime attack detection tells you *what is happening* in real-time - exploit attempts against known weaknesses, with forensic context. This allows for immediate investigation and mitigation and correlates attack telemetry to vulnerabilities already cataloged, keeping SOC-style investigations inside Observability Cloud.

### Accessing Attack Data

> *"Shift from periodic scanning to runtime-aware threat detection."*

{{% exercise title="Review the Attacks list" %}}

1. From **APM → Application Security**, select the **Attacks** tab.
![APM Application Security navigation highlighting the Attacks tab](../images/06-attack-nav.webp)

2. Review the attacks list. For each row, note:
    - **Attack type** - Classification of the exploit attempt
    - **CVE Reached** - How many CVE weaknesses are implicated
    - **Environment & Service** - Which entities in your stack are impacted
![Attacks list showing attack type, CVEs reached, environment, and affected service](../images/06-attack-view.webp)
{{% /exercise %}}

### Investigate Attack Detail

Having full context of the attack helps in actioning mitigation and remediation for it. It is important to know what kind of attack is active, where it is happening, what actions the bad actor has executed and what the vulnerable entry points are.

{{% exercise title="Investigate an attack detail" %}}

1. Select one attack activity to open the detailed view.
![Selecting an attack activity from the Attacks list to open its detail view](../images/06-attack-select.webp)

2. Review forensic fields:
    - Attacked **service**, **environment**, and **CVE**
    - **Sequence of events** and actions performed
    - Specific **event** and **trigger**
    - **Vulnerable Method** - where in the code this vulnerability risk exists
![Attack detail view showing the attacked service, environment, CVE, sequence of events, trigger, and vulnerable method](../images/06-attack-details.webp)
{{% /exercise %}}

{{% notice title="Note" style="info" %}}
    - This is just a subset of available context to review. Take some time to review all the details shown in this detailed view.
    - Click through other Attack Types to review the context available for each. Some of the details may differ depending on the type of attack.
{{% /notice %}}

### Code-Level Forensics

> *"Identifying exactly which line of code was accessed during this exploit shortens the loop from alert to remediation."*

{{% exercise title="Inspect the stack trace" %}}

1. Scroll to the **Stack Trace** attribute at the bottom of the attack detail.
  ![Stack Trace attribute at the bottom of the attack detail view](../images/06-attack-forensics-sel.webp)
2. Expand the stack trace.
3. Identify the frame and line reference for code accessed during the exploit.
  ![Expanded stack trace showing the frame and line of code accessed during the exploit](../images/06-attack-forensics.png)
{{% /exercise %}}

### What you learned

- How the Attacks tab surfaces exploit activity correlated to cataloged CVEs.
- How attack detail provides SOC-ready forensic context inside Observability.
- How stack traces bridge security alerts to developer-ready remediation.
