---
title: 7. Build the Performance Path
weight: 7
---

## Why Performance is a separate path

Coverage detectors page when telemetry stops. Performance detectors page when **reporting** checkout is slow or returning errors. Mixing them produces either noise or a green SLO on a partial fleet. This module creates the Performance chart, a detector on `service.request`, the coverage-and-performance dashboard, and an SLO scoped to the reporting population.

{{% notice title="Note" style="info" %}}
If `service.request` is strongly cyclical (i.e. traffic follows business hours), do **not** pick a static latency line in module 7. Use a built-in dynamic or percentile condition, or stick to error count (`sf_error:True`) for this workshop.
{{% /notice %}}

### Create the Performance chart from the clipboard

{{% notice title="Exercise" style="green" icon="running" %}}

1. In Metric Explorer, on the clipboard, select **`service.request`** with checkout pod filters from the **Reporting** list (deselect mute pods if they are still in scope).

2. Select **Create chart**. Confirm Chart Builder shows `service.request` and the same filters.

3. Set the plot analytics: **percentile 99** (latency) on one plot. Add a second plot: **count**, filter `sf_error:True` (errors).

4. Title the chart `checkout performance — service.request p99 and errors`. Save to your **user dashboard group** as a new dashboard named `Checkout — coverage and performance`.

![metric-explorer](../images/07-create-chart.png)

{{% /notice %}}

### Create the Performance detector

{{% notice title="Exercise" style="green" icon="running" %}}

1. Return to Metric Explorer clipboard (`service.request`, reporting pods). Select **Create detector**.

2. Alert on `service.request`. If the 24-hour clipboard was **not** a smooth daily cycle, use a **static threshold** on p99 only after you pick a number you saw on the plot. If it **was** cyclical, use a **dynamic** / duration-based built-in condition, or alert on **error count** (`sf_error:True`) instead.

3. Severity **Major**. Name `checkout-performance-service.request-p99` (or `-errors`). Paste the Explorer URL into the message. Mute unless the facilitator activates.

![metric-explorer](../images/07-create-detector.png)

{{% /notice %}}

### Finish the coverage and performance dashboard

{{% notice title="Exercise" style="green" icon="running" %}}

1. Open `Checkout — coverage and performance`. Add charts (Create chart from Explorer, or copy) for:
   - `container.cpu.usage` (Coverage — fleet)
   - `cpu.utilization` (related **host**, from the node you walked)
   - `k8s.container.restarts` (why gaps happen)

2. Add a **Text note** containing the Explorer URL and the two population fractions from module 3 (`service.request` vs `container.cpu.usage`).

3. From the dashboard actions, open **Event overlay** (or add an **Event feed** chart) and include the Coverage heartbeat and Performance detectors if they created events.

4. Add a **dashboard variable** for `sf_environment` (or `service.name`) if time allows.

{{% /notice %}}

### Create the SLO — only with an explicit scope

{{% notice title="Exercise" style="green" icon="running" %}}

1. Go to **Alerts → Service level objectives → Create SLO**.

2. Metric type **Service & endpoint**. Environment: workshop `astronomy-shop-*`. Service: **`checkout`**. Indicator: **Request latency** or **Request success**.

3. Set a target (for example 99%) and a compliance window. For alerting, leave **Breach** on; optionally enable **Error budget** and **Burn rate**.

4. Name it `checkout-performance-slo` and, in the description, write: `Scoped to pods that emit service.request. Mute fleet is tracked by checkout-coverage-cpu-heartbeat. Do not treat this SLO as 100% fleet coverage.`

{{% /notice %}}

{{% notice title="Note" style="info" %}}
If the facilitator is short on time, skip the SLO create and keep the description as a dashboard text note. An SLO without a documented reporting population can result in recreation of an unscoped, partial-fleet SLO chart or detector.
{{% /notice %}}

#### Knowledge Check

From the workshop exercises covered, when do you think it is legitimate to create a checkout latency SLO on `service.request`?

{{< details summary="Click here to see the answer" >}}
When you clearly state the denominator: Include only the population that emits `service.request`excluding the Mute pods which are best covered by Coverage heartbeats on `container.cpu.usage` not by the SLO. 
{{< /details >}}

### What you learned

- How to chart and detect `service.request` (p99 and `sf_error:True`) only for reporting pods i.e. excluding mute poda.
- How host `cpu.utilization` and pod `container.cpu.usage` can sit on the same coverage-and-performance dashboard.
- Why an SLO is considered only after Coverage detectors exist and why it is important to document reporting population.
