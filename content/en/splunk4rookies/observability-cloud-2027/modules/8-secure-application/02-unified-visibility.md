---
title: 2. Unified Visibility
weight: 2
---

## Why Unified Visibility Matters

When reliability and security live in separate tools, prioritization conversations stall. SREs ask *what broke?* while AppSec asks *what is exploitable?* and neither view shows services that are simultaneously unhealthy and high-risk.

Splunk Secure Application surfaces vulnerability and attack summaries alongside golden signals on **APM Overview**, **Service Map**, and the **per-service Application Security** workspace. Engineering, application security, and SecOps can share one runtime view without a duplicate agent or workflow.

### Security posture on APM Overview

We are bringing security together with reliability, allowing teams to review Application Security risks in the same place they understand application performance and behavior.

{{% exercise title="Review security posture on APM Overview" %}}

1. Navigate to **APM → Overview**.
2. Set the **environment** filter to 'astronomy-shop-*'.
3. Scroll to the **Services** tab.

Observe each service row: alongside standard health metrics, you should see runtime vulnerability and threat profile summaries for instrumented services - counts of critical and high CVEs and attacks.

![APM Overview Services tab showing runtime vulnerability and threat profile summaries alongside service health metrics](../images/02-overview.webp)
{{% /exercise %}}

### Service Map runtime security widgets

Visibility into a summarized view of the top vulnerabilities (CVE title, ID, CVSS score, libraries) and any attack activity (type and outcome) in a centralized and correlated view of a service.

{{% exercise title="Explore Service Map runtime security widgets" %}}

1. Navigate to **APM → Service Map**.
2. Open the **Services** filter and select **'ad'**.
3. Click the **`ad`** node in the service map.
4. Scroll to the **Runtime Vulnerabilities** and **Attacks** widgets (right-hand side of screen).

![APM Service Map with the ad service selected, showing Runtime Vulnerabilities and Attacks widgets on the right](../images/02-servicemap.webp)
{{% /exercise %}}

(Optional) - Drill into a vulnerability or attack detail (from the relevant widget) to review the navigation path.

{{% notice title="Note" style="info" %}}
This view highlights blast-radius thinking, where issues are framed next to all related dependencies, application traffic and performance patterns.
{{% /notice %}}

### What you learned

- How to correlate service health with vulnerability and threat profiles on APM Overview.
- How Service Map widgets frame security issues in topology context.
- How per-service Application Security keeps triage inside the APM workspace.
