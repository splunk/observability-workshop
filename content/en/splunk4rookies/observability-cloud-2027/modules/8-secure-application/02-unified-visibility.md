---
title: 2. Unified Visibility
weight: 2
---

## Why Unified Visibility Matters

When reliability and security live in separate tools, prioritization conversations stall. SREs ask *what broke?* while AppSec asks *what is exploitable?* and neither view shows services that are simultaneously unhealthy and high-risk.

Splunk Secure Application surfaces vulnerability and attack summaries alongside golden signals on **APM Overview**, **Service Map**, and the **per-service Application Security** workspace. 

Engineering, application security, and SecOps can share one security risk profile view without a requiring duplicate agents or workflows.

{{% notice title="Entry Points" style="info" %}}
Let's now explore the various ways to access application security markers in Splunk Observability Cloud. 
{{% /notice %}}

### Organization Level Security Posture

Most application owners do not start the day in a vulnerability console. They start here - in APM because this is where the service health details are highlighted. 

What we are going to show is that you do not have to leave this experience to understand security risk or decide what to fix first.

{{% exercise title="Review security posture on APM Overview" %}}

1. Navigate to **APM → Overview**.
2. Set the **environment** filter to 'astronomy-shop-*'.
3. Navigate down to the **Services** tab.

Here we can start to observe each service row: Alongside standard health metrics, you should see runtime vulnerability and threat profile summaries for instrumented services - showing counts of critical and high CVEs as well as the number of exploited vulnerabilities.

![APM Overview Services tab showing runtime vulnerability and threat profile summaries alongside service health metrics](../images/02-overview.webp)
{{% /exercise %}}

### Service Map runtime security widgets

Another view that most application users use is the ServiceMap which shows the outlay of all the intergrated services. This view also gives us visibility into a summarized view of the top vulnerabilities (CVE title, ID, CVSS score, libraries) and any attack activity (type and outcome) in a centralized and correlated view of a service.

{{% exercise title="Explore Service Map runtime security widgets" %}}

1. Navigate to **APM → Service Map**.
2. Open the **Services** filter and select **'ad'**.
3. Click the **`ad`** node in the service map.
4. Scroll to the **Runtime Vulnerabilities** and **Attacks** widgets (right-hand side of screen).

![APM Service Map with the ad service selected, showing Runtime Vulnerabilities and Attacks widgets on the right](../images/02-servicemap.webp)
{{% /exercise %}}

{{% notice title="Note" style="info" %}}
The service map view highlights blast-radius thinking, where issues are framed next to all related dependencies, application traffic and performance patterns.
{{% /notice %}}

### What you learned

- How to correlate service health with vulnerability and threat profiles at the enterprise level.
- How per-service Application Security keeps triage inside the APM workspace.
- How Service Map widgets frame security issues in topology context.
