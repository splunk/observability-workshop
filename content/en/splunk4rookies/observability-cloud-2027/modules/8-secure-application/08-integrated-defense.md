---
title: 8. Integrated Defense
weight: 8
---

## Why Integration Completes the Enterprise Defense Story

Detecting vulnerabilities and attacks inside Observability is only part of the security journey. SecOps teams usually work in SIEM tools. If vulnerability and attack findings do not reach those tools, security management falls back to duplicate tickets and stale exports.

Splunk Secure Application closes the loop with **notification rules** that stream findings to SIEM solutions like Splunk Enterprise Security.

### Connect with SecOps via SIEM integration

Notification integrations are configured to send vulnerability and attack events to the selected SIEM solution, giving the SecOps teams visibility into runtime risks in real-time.

{{% exercise title="Explore SIEM notification rules" %}}

1. Navigate to **APM → Application Security → Notifications**.
![APM Application Security navigation highlighting the Notifications tab](../images/06-notification-sel.webp)

2. Review any existing notification rules (the demo tenant may have a pre-provisioned Splunk ES integration).
3. Click **Create Notification Rule** to walk through the configuration flow:
    - **Trigger** - Select vulnerability or exploit event types
    - **Destination** - Choose supported integration (e.g., Splunk ES HTTP Event Collector)
    - **Credentials** - Reference vault-managed secrets
![Create Notification Rule configuration showing trigger, destination, and credentials options](../images/06-notification.webp)
{{% /exercise %}}

> *"Single pipeline from runtime findings to SOC visibility with no duplicate workflow - SecOps gets these events with full context."*

### What you learned

- How notification rules feed Observability-native findings into Splunk ES and other SOC tools.
- How to discuss the block-attacks roadmap without overstating current availability.
- How modernized defenses combine runtime detection with existing SecOps workflows.
