---
title: 10. Integrated Defense
weight: 10
---

## How Integration Completes the Defense Story

Detecting vulnerabilities and attacks inside Observability is only part of the security journey. SecOps teams usually work in SIEM tools. If vulnerability and attack findings do not reach those tools, security management falls back to duplicate tickets and stale exports.

Splunk Secure Application closes the loop with **notification rules** that stream findings to SIEM solutions like Splunk Enterprise Security.

### Connect with SecOps via SIEM integration

We can engage SecOps teams by creating a Notification Rule that streams vulnerability & exploit events to SIEM & Security Tools → seamlessly feeding Observability findings into the SOC story in real-time.

> [!NOTE]
> For this workshop, we will walk through the process for creating notifications - we will not be setting up actual integrations.

{{% exercise title="Explore SIEM notification rules" %}}

1. Navigate to **APM → Application Security → Notifications**.
![APM Application Security Notifications tab](../images/10-notification-sel.webp)

2. Click **Create Notification Rule** to launch the Notification configuration view.
![Create New Notifications setup](../images/10-notification-btn.webp)
![Create Notification Wizard](../images/10-notification-wiz.webp)
3. Let's now walk through the configuration flow:
    - **Rule name** - Unique identifier for the rule setting
    - **Rule for** - Select whether rule is for vulnerability or attack event types
    - **Triggers** - Select which CVE severity[ies] this rule will cover
    - **Checkbox** - Select whether you would like to only send CVE events when an exploit has been recorded. This will reduce the amount of events sent, allowing teams to focus on the high risk vulnerabilities that have active threats against them.
    - **URL** - Supported integration path (e.g., Splunk ES HTTP Event Collector)
    - **Bearer token** - Reference vault-managed secrets
    - **Environment** & **Service** filters - Select the scope of services this rule applies to.
{{% /exercise %}}

> *"SecOps teams can now get full visibility into runtime vulnerabilities and exploits - without generating a duplicate workflow - in the tool[s] they already use."*

### What you learned

- How notification rules feed Observability-native findings into other SOC tools.
- How modernized defenses combine real-time runtime detection with existing SecOps workflows.
