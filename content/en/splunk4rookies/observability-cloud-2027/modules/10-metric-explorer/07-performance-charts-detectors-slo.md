---
title: 7. Build the Performance Assets
weight: 7
---

## Why Performance is a separate path

Coverage detectors page when telemetry stops. Performance detectors page when **reporting** checkout is slow or returning errors. Mixing them produces either noise or a green SLO on a partial fleet. 

This module creates the Performance chart, a detector on `service.request`, the coverage-and-performance dashboard, and an SLO scoped to the reporting population.

{{% notice title="Note" style="info" %}}
If `service.request` is strongly cyclical (i.e. traffic follows business hours), do **not** pick a static latency option. Use a built-in dynamic or percentile condition, or stick to error count (`sf_error:True`).
{{% /notice %}}

### Create the Performance chart from the clipboard
Return to Metric Explorer, and apply the relevant filters `sf_environment` + `service.name` + `Service Instance` and select the `service.request` metric to load the clipboard.

{{% notice title="Exercise" style="green" icon="running" %}}
1. From the clipboard, select **`service.request`** from the **Reporting** list (deselect any mute pods).
2. Select **Create chart**.
![metric-explorer](../images/07-clipboard-si.webp) 
3.Confirm Chart Builder shows `service.request` and the same filters.
![metric-explorer](../images/07-clipboard-sicr.webp)
3. Set the plot analytics: **percentile 99** (latency) on one plot. 
![metric-explorer](../images/07-clipboard-pct.webp)
![metric-explorer](../images/07-clipboard-pct1.webp)
4.Clone the plot to create a second one: et the plot analytics to **count**, filter `sf_error:True` (errors).
![metric-explorer](../images/07-clipboard-cnt.webp)
![metric-explorer](../images/07-clipboard-err.webp)
4. Title the chart `checkout performance - service.request p99 and errors`.
![metric-explorer](../images/07-chart-nm.webp)
5. Save to your **user dashboard group** as a new dashboard named `Checkout - coverage and performance`.

{{% /notice %}}

### Create the Performance detector

{{% notice title="Exercise" style="green" icon="running" %}}

1. Return to Metric Explorer clipboard window (`service.request`, reporting pods) and select **Create detector**.
![metric-explorer](../images/07-create-det.webp)
2. Alert on `service.request`. 
![metric-explorer](../images/07-serv-det1.webp)
3. Select settings - `Static threshold`
> [!NOTE]
> From our examples, we saw that the clipboard was **not** a smooth daily cycle, so we will use a **static threshold** on p99 after picking a number from on the plot. If it **was** cyclical, we would use a **dynamic** / duration-based built-in condition, or alerted on **error count** (`sf_error:True`) instead.
![metric-explorer](../images/07-serv-det2.webp)
3. Set the severity to `Major` and Paste the Explorer URL into the message. 
4. **Recipients**: skip or add a workshop channel provided by your facilitator.
5. Name the rule 'checkout-performance-service.request-p99` and click 'Activate..'
![metric-explorer](../images/07-serv-detector.webp)

{{% /notice %}}

### Finish the coverage and performance dashboard

{{% notice title="Exercise" style="green" icon="running" %}}

1. Open `Checkout - coverage and performance` and add charts from Explorer, or copy from existing one) for:
   - `container.cpu.usage` (Coverage - fleet)
   - `cpu.utilization` (related **host**, from the node you walked)
   - `k8s.container.restarts` (why gaps happen)
2. Add a `Text note` containing the Explorer URL and the two population fractions from Module 3 (`service.request` vs `container.cpu.usage`).
![metric-explorer](../images/07-chart-note.webp)
4. (Optional) - Add a `dashboard variable` for `sf_environment` (or `service.name`). Navigate to the 3 dots on the top rights of your dashboard -> More dashboards actions -> Dashboard variables
![metric-explorer](../images/07-chart-var.webp)
3. (Optional) -  From the dashboard actions, open `Event overlay` (or add an **Event feed** chart) and include the Coverage heartbeat and Performance detectors if they created events.
![metric-explorer](../images/07-chart-olay.webp)
{{% /notice %}}

### Create the SLO with an explicit scope

{{% notice title="Exercise" style="green" icon="running" %}}

1. Go to **Alerting → Service level objectives → Create SLO**.
![metric-explorer](../images/07-slo-select.webp)
2. Metric type **Service & endpoint**. Environment: workshop `astronomy-shop-*`. Service: **`checkout`**. Indicator: **Request latency** or **Request success**.
![metric-explorer](../images/07-slo-select1.webp)
3. Set a target (for example 99%) and a compliance window. 
![metric-explorer](../images/07-slo-select2.webp)
4. For alerting, leave **Breach event** on; optionally enable **Error budget** and **Burn rate**.
![metric-explorer](../images/07-slo-select3.webp)
4. Name it `checkout-performance-slo` save.

{{% /notice %}}

{{% notice title="Note" style="info" %}}
If the facilitator is short on time, skip the SLO create and keep the description as a dashboard text note. You can also add the created SLO to the dashboard created in the earlier steps
{{% /notice %}}

#### Knowledge Check

From the workshop exercises covered, when do you think it is legitimate to create a checkout latency SLO on `service.request`?

{{< details summary="Click here to see the answer" >}}
When you clearly state the denominator: Include only the population that emits `service.request` excluding the Mute pods which are best covered by Coverage heartbeats on `container.cpu.usage` not by the SLO. 
{{< /details >}}

### What you learned

- How to chart and detect `service.request` (p99 and `sf_error:True`) only for reporting pods i.e. excluding mute poda.
- How host `cpu.utilization` and pod `container.cpu.usage` can sit on the same coverage-and-performance dashboard.
- Why an SLO is considered only after Coverage detectors exist and why it is important to document reporting population.
