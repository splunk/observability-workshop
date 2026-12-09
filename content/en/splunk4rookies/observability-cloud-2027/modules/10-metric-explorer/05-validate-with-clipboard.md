---
title: 5. Validate with Clipboard
weight: 5
---

## Using the clipboard

Chart Builder should not be the first place you learn that a series is stale, cyclical, or unfiltered. The **Metrics clipboard** plots the metrics you already selected, keeps **entity filters**, and lets you compare data up to the Last 8 days - giving you a visual preview of the data.

### Plotting Coverage vs Performance signals

{{% notice title="Exercise" style="green" icon="running" %}}

1. Return to the **Metrics tabs** of the checkout pods (module 4).
2. Find & check **`container.cpu.usage`** so it appears on the clipboard at the bottom of the page.
3. (Optional) - Find & check **`k8s.container.ready`**, and host **`cpu.utilization`** so they both appear on the clipboard.
4. (Optional) - Find & check **`service.request`** metric so it appears on the clipboard.
![metric-explorer](../images/05-clipboard-nodata.webp)

> [!NOTE]
>The output (depending on whether you have the reporting instance context) may appear with a 'warning' icon for the `service.request` metric as shown above. This indicates that the metric is not available for plotting - another sign of **covergage gap** that may influence how we setup performance reporting.
{{% /notice %}}

### Use time range and inactive series

{{% notice title="Exercise" style="green" icon="running" %}}

1. Set the clipboard time picker to **Last 1 day**.
2. Toggle **Show Inactive**.
3. Compare the `service.request` plot to `container.cpu.usage`.
4. Copy the **browser URL** of this clipboard view into a scratch note - we will use this in later modules.
![metric-explorer](../images/05-clipboard-time.webp)

> [!NOTE]
> We pick a 'Time Range' such as Last 1 day to see series over an extended period of time. This can be helpful in detecting metric series reporting that stopped or was intermittently reporting. 
> 'Show Inactive' toggle is **optional** and will be available to enable for metrics that were previously reporting but are no longer reporting.
{{% /notice %}}

#### Knowledge Check
Why would we want to add `cpu.utilization` from the **node** and `container.cpu.usage` from the **pod** instead of having just one CPU measurement?

{{< details summary="Click here to see the answer" >}}
They are different MTS with different dimensions. Host `cpu.utilization` is node saturation (noisy neighbor) while the `container.cpu.usage` is the checkout container metric.
{{< /details >}}

### What you learned

- How to use the clipboard to validate metric data before committing to charts or detectors.
- How to put several metrics e.g. `service.request`, `container.cpu.usage`, `k8s.container.ready`, and host `cpu.utilization` on one clipboard.
- Why Last 1 day + Show Inactive is an important validation step..
- How to use the Explorer URL as an artifact.
