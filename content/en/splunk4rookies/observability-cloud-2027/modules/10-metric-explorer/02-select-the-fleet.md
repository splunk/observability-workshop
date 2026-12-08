---
title: 2. Select the Fleet
weight: 2
---

## Why entity selection is criteria is important
 
APM Service Instance emits `service.request` while a Kubernetes Pod emits `container.cpu.utilization`, `k8s.container.ready`, `k8s.pod.network.io`. We will select both fleets in this module and reuse them in module 3.

{{% notice title="Note" style="info" %}}
If we start from the metric name, we may silently include other services or drop mute pods. Selecting the fleet first makes the denominator visible.
{{% /notice %}}


### Confirm Kubernetes pods for Coverage Track

{{% notice title="Exercise" style="green" icon="running" %}}

1. In Metric Explorer, select the **Entities** tab.
2. Open **Add filters**. Set **Entity Type** to **Kubernetes** -> **Pod**.
![metric-explorer](../images/02-filter-fleet.webp)
3. Add a dimension filter for the workshop environment: `sf_environment` matching `astronomy-shop-*`.
4. Add a workload filter with `service.name:checkout` and | or `service.name:checkout` check that it returns pod data.
![metric-explorer](../images/02-filter-fleet2.webp)

{{% /notice %}}

{{% notice title="Note" style="info" %}}
 The `checkout` filter is the primary SLO use-case for this workshop. In later modules, if the coverage bar is 100%, we will add filters for `frontend` or `paymentservice` **as secondary groups** in order to see uneven coverage.
{{% /notice %}}

### Confirm the Performance fleet (APM service instances)

{{% notice title="Exercise" style="green" icon="running" %}}

1. Change Entity Type to **Application Performance Monitoring** -> **Service Instance**.
![metric-explorer](../images/02-perf-fleet.webp)
2. Filter `sf_environment` to `astronomy-shop-*`.
3. Filter `service.name` to `checkout`.
![metric-explorer](../images/02-perf-fleet2.webp)
5. Keep this APM selection for the start of module 3 (or be ready to re-apply the same filters).

{{% /notice %}}

### What you learned

- That the SLO denominator needs to be a selected entity set.
- How to isolates the fleet using `sf_environment` + `service.name` + pod filters.
- Sampling population with multi-select.