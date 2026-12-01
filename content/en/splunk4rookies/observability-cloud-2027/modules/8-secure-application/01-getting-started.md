---
title: 1. Getting Started
weight: 1
---

During this workshop, we'll explore:

- How to navigate various entry points into the Application Security view.
- How to inventory runtime vulnerabilities and correlate security posture with application health.
- How to prioritize findings using threat-informed risk scoring.
- How to guide remediation, manage vulnerability status, and review library hygiene.
- How to investigate runtime attacks and integrate notifications with SecOps.
- How to use Ai Assistant's integration and breaking changes capability to validate fixes before rolling out to production. 

For the workshop, a shared tenant is provided that contains Application Security telemetry (runtime vulnerabilities, library inventory, and attack events).

{{% notice title="Note" style="info" %}}
The tenant has been pre-configured with APM-instrumented microservices without deploying additional agents beyond existing Observability instrumentation.
{{% /notice %}}

## Access Splunk Observability Cloud

{{% exercise title="Access Splunk Observability Cloud" %}}

1. Open your browser and sign in to **Splunk Workshop Realm* - (credentials provided by your workshop facilitator).
2. From the left navigation, expand **APM** - you will see the Application Security menu option.
3. Note the workshop **environment** filter you will use: `astronomy-shop-*` and `ad`

![Splunk Observability Cloud home page with APM expanded in the left navigation showing Application Security](../images/01-home.webp)

{{% /exercise %}}

### What you learned

- How to access the workshop tenant and confirm Application Security entitlements.
- Which core capabilities you will exercise during the workshop.
- Which environment and service anchor the workshop walkthrough.
