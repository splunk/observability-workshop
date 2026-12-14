---
title: Introduction to Observability Cloud
linkTitle: Introduction
weight: 1
layout: chapter
time: 60 minutes
description: In one hour, we take you through hands-on troubleshooting against a fully instrumented Kubernetes microservices application using Splunk Observability Cloud.
badge: "New"
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/
product:
  - ["APM", "Application Monitoring", "pink"]
  - ["RUM", "Real User Monitoring", "blue"]
  - ["LOGS", "Observability Logs", "magenta"]
  - ["Synthetics", "Synthetic Monitoring", "purple"]
params:
  images:
    - images/featured-o11y.webp
---
{{< presenter >}}
Before the workshop begins, configure the Astronomy Shop’s feature flags:

* Open the *Astronomy Shop URL* provided for your workshop.
* Append `/Feature` to the URL to open the *Feature* page.
* Disable all active demonstrations except **paymentFailure**.
* Set **paymentFailure** to **50%**.

This ensures that approximately half of the payment requests fail, producing the telemetry required for the workshop exercises.

![Feature flag configuration with paymentFailure set to 50%](images/flagd-payment.webp)
{{< /presenter >}}

## Introduction

Gain hands-on experience troubleshooting issues using Splunk Observability Cloud. You'll work with a fully instrumented microservices application — the **Astronomy Shop** — running on Kubernetes and sending metrics, traces, and logs for real-time analysis.

{{% notice title="Note" style="info" %}}
Depending on where this workshop is run, the headers for the Splunk Observability suite may look different:

* **Cisco Cloud Control** — a light (white) header
* **Splunk Observability Cloud** — a dark header

![Cisco Cloud Control and Splunk Observability headers](images/headers.webp)

Use the left navigation and page titles to follow the steps. Ignore header color differences between your screen and the screenshots — this does not impact the workshop.
{{% /notice %}}

<!-- Along the classic troubleshooting path you'll also meet the newest members of the platform: the **AI Assistant** and the **AI Troubleshooting Agent**, which turn plain-English questions and firing alerts into evidence-backed root cause analysis. -->

## Workshop Overview

In this 1-hour hands-on session, you'll cover:

* **Generate Real User Data** - Browse the Astronomy Shop website to generate metrics, traces, and logs
* **RUM** - Identify poorly performing browser sessions and begin troubleshooting
* **APM** - Link front-end RUM traces to back-end APM traces to detect anomalies and errors
* **Logs** - Follow Related Content from a trace and identify the cause of the payment failure
* **Synthetics** - Set up 24/7 monitoring with synthetic tests running every minute
<!-- - **AI-Assisted Troubleshooting** - Let the AI Assistant and AI Troubleshooting Agent accelerate root cause analysis
 -->
