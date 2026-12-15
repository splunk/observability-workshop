---
title: 6. Track 1 - Coverage Detectors
weight: 6
---

## Why Coverage should be its own detector

Splunk’s **Heartbeat Check** is the built-in condition for “this MTS should keep reporting” and that is useful for ensuring all entities are emitting metrics.

In this module, we will attach it to signals with **verified 100% population** because **Coverage detectors** belong on a metric you expect at ~100% ( e.g. `container.cpu.usage` or `k8s.container.ready`).

{{% notice title="Note" style="info" %}}
A **Heartbeat** on a metric that **some pods never emit** will fire forever for the mute class. For this module, will not attach Heartbeat to `service.request` as a coverage check since population is already 50%. 
{{% /notice %}}

> [!NOTE]
Missing telemetry from reporting entities is a different failure mode and is not covered in this workshop. 

### Create a heartbeat on container CPU

{{% notice title="Exercise" style="green" icon="running" %}}

1. On the clipboard, leave **`container.cpu.usage`** selected (checkout pod filters still applied). Select **Create detector**.
![metric-explorer](../images/06-clipboard-create.webp)
2. This will load the New Alert Rule wizard. On **Alert signal**, confirm the metric is `container.cpu.usage` and that filters include `sf_environment` / `astronomy-shop-*` and checkout (`service.name`).
![metric-explorer](../images/06-clipboard-signal.webp)
3. On **Alert condition**, choose `Heartbeat Check`.
![metric-explorer](../images/06-clipboard-cond.webp)
4. On **Alert settings**, set **Hasn’t reported for** to `15 minutes`. Preview the chart.
![metric-explorer](../images/06-clipboard-sett.webp)
5. On **Alert message**, severity `Minor`. In the message body, paste the **Explorer URL** (from module 5). 
6. (Optional) - Add a tip: `Mute pods: confirm k8s.container.ready and service.request population before treating this as an app outage.` Click 'Done Editing' to continue.
![metric-explorer](../images/06-clipboard-msg.webp)
7. **Recipients**: skip or add a workshop channel provided by your facilitator.
8. Name the rule `checkout-coverage-cpu-heartbeat-15m` and click 'Activate..'
![metric-explorer](../images/06-clipboard-nm.webp)
9. Next **Mute** the detector to reduce alert noise. Activate **only if the facilitator says to**.
![metric-explorer](../images/06-clipboard-mute.webp)

{{% /notice %}}

### Clone severities and add a ready signal
Let us now create our second detector for a different severity.

{{% notice title="Exercise" style="green" icon="running" %}}

1. On the detector **Alert Rules** tab, **Clone** the 15-minute rule. 
![metric-explorer](../images/06-clipboard-clone.webp)
2. Click 'Edit' and Set the 'Hasn't reported for' to `30 minutes`, 'Severity' to  `Major`, name to `checkout-coverage-cpu-heartbeat-30m`.
![metric-explorer](../images/06-clipboard-30m.webp)
2. Clone again: and Set the 'Hasn't reported for' `60 minutes`, 'Severity' to `Critical`, name to `checkout-coverage-cpu-heartbeat-60m`.
![metric-explorer](../images/06-clipboard-all.webp)
3. Optional if time remains: **Create detector** again from clipboard metric **`k8s.container.ready`**, Heartbeat or a threshold when ready is 0. Name `checkout-coverage-container-ready`.

{{% /notice %}}

#### Knowledge Check

Why is Heartbeat on `container.cpu.usage` the Coverage detector, while a threshold on `service.request` is not?

{{< details summary="Click here to see the answer" >}}
`service.request` is missing on mute pods, so a latency/error detector on will **never fire for mute pods** because there is no metric series to exceed a threshold - and requires a dedicated coverage detector. 

`container.cpu.usage` on the other hand, is the exported container CPU signal that exists for every selected pod.
{{< /details >}}

### What you learned

- Why mute pods require a Heartbeat on 100% coverage metrics like `container.cpu.usage`, not a latency rule on `service.request` which has a population coverage of 50%.
- How to use cloning e.g. 15 / 30 / 60 minute rules, to map to different severities e.g. Minor / Major / Critical .
- How to add Explorer URL context in the alert message to allow teams to validate metric availability | population coverage.
