---
title: 1. Getting Started
weight: 1
---

## Overview

This workshop will look to answer *"Are we setting the right SLO for the fleet we actually run?"* 

{{% notice title="Note" style="info" %}}
- A shared tenant is provided with Astronomy Shop telemetry (APM, Kubernetes, Host Metrics). 
- Sign in with credentials provided your facilitator. 
- Do not use personal access tokens in this lab.
{{% /notice %}}

### Sign in and open Metric Explorer

{{% notice title="Exercise" style="green" icon="running" %}}

1. Open your browser and sign in to the **Splunk Workshop Realm** (credentials from your facilitator).
- **NOTE:** This org already has the required `sf_environment:*` value.
2. Confirm you land on the **Splunk Observability Cloud** home page.
3. From the left navigation, select **Metrics → Metric Explorer**. 
4. Confirm you see two tabs: **Metrics** and **Entities**.
5. Note the environment you will filter on: `astronomy-shop-*` using dimension `sf_environment`:`astronomy-shop-*`.

![metric-explorer](../images/01-home.webp)

{{% /notice %}}

### Confirm the required metrics exist

{{% notice title="Exercise" style="green" icon="running" %}}

1. Stay on the **Metrics** tab. In the search bar, type `service.request` and press Search / Apply.
2. Clear the search. Type `container.cpu.usage` and confirm results.
3. Clear the search. Type `service.request` and confirm results.

![metric-explorer](../images/01-metric-roster.webp)

{{% /notice %}}

{{% notice title="Note" style="info" %}}
Make sure to add a filter `sf_environment:astronomy-shop-*`.
{{% /notice %}}

### What you learned

- How to navigate to Metric Explorer and search for metrics.
- How to apply filters `astronomy-shop-*` to searches.
