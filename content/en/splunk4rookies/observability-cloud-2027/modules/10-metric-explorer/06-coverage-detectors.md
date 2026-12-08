---
title: 6. Build Coverage Detectors
weight: 6
---

## Why Coverage should be its own detector

When a latency detector on `service.request` **never fires for mute pods** - there is no series to exceed a threshold. Splunk’s **Heartbeat Check** is the built-in condition for “this MTS should keep reporting.” We will now use this to attach it to signals with **verified 100% population**, not to the partial SLI.

> [!NOTE]
Missing telemetry is a different failure mode and is not covered in this workshop. 

### Create a heartbeat on container CPU

{{% notice title="Exercise" style="green" icon="running" %}}

1. On the clipboard, leave **`container.cpu.usage`** selected (checkout pod filters still applied). Select **Create detector**.

![metric-explorer](../images/06-clipboard-create.webp)

2. On **Alert signal**, confirm the metric is `container.cpu.usage` and that filters include `sf_environment` / `astronomy-shop-*` and checkout (`service.name`).

3. On **Alert condition**, choose **Heartbeat Check** (has not reported for …).

4. On **Alert settings**, set **Hasn’t reported for** to **15 minutes**. Preview the chart.

5. On **Alert message**, severity **Minor**. In the message body, paste the **Explorer URL** (from module 5). Add a tip: `Mute pods: confirm k8s.container.ready and service.request population before treating this as an app outage.`

6. **Recipients**: skip or add a workshop channel. **Mute** the detector unless the facilitator activates.

7. Name the rule `checkout-coverage-cpu-heartbeat-15m`. Activate **only if the facilitator says to**.

![metric-explorer](../images/06-heartbeat.png)

{{% /notice %}}

### Clone severities and add a ready signal

{{% notice title="Exercise" style="green" icon="running" %}}

1. On the detector **Alert Rules** tab, **Clone** the 15-minute rule. Set the clone to **30 minutes**, severity **Major**, name `checkout-coverage-cpu-heartbeat-30m`.

2. Clone again: **60 minutes**, **Critical**, `checkout-coverage-cpu-heartbeat-60m`.

3. Optional if time remains: **Create detector** again from clipboard metric **`k8s.container.ready`**, Heartbeat or a threshold when ready is 0. Name `checkout-coverage-container-ready`.

{{% /notice %}}

{{% notice title="Note" style="info" %}}
Do not attach Heartbeat to `service.request` as your only coverage check if population is already 50%. Heartbeat on a metric that **some pods never emit** will fire forever for the mute class. Coverage detectors belong on a metric you expect at ~100% ( e.g. `container.cpu.usage` or `k8s.container.ready`).
{{% /notice %}}

#### Knowledge Check

Why is Heartbeat on `container.cpu.usage` the Coverage detector, while a threshold on `service.request` is not?

{{< details summary="Click here to see the answer" >}}
`service.request` is missing on mute pods, so a latency/error threshold cannot see them. `container.cpu.usage` ont he other hand, is the exported container CPU signal that exists for every selected pod.
{{< /details >}}

### What you learned

- Why mute pods require a Heartbeat on 100% coverage metrics like `container.cpu.usage`, not a latency rule on `service.request` which has a population coverage of 50%.
- How to use cloning e.g. 15 / 30 / 60 minute rules, to map to different severities e.g. Minor / Major / Critical .
- How to add Explorer URL context in the alert message to allow teams to validate metric availability | population coverage.
