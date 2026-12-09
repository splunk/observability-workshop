---
title: 3. Check Coverage
weight: 3
---

## Importance of coverage on charts, detectors and SLOs

Coverage is critical because to ensure the SLOs are comprehensively computed. If for example only 70% of selected checkout pods emit the `service.request` metric, it means that a 99.9% latency SLO is reflective of only the instrumented minority. 

That split is the **coverage check** that is read from the **Population** insights. We will review two entity types for this exercise for coverage.
- APM service instances - `service.request` metrics 
- Kubernetes pods - `container.cpu.usage` metrics

### 1. Read infra population on Kubernetes pods

{{% notice title="Exercise" style="green" icon="running" %}}

1. Reset the Entity Category to `Kubernetes` and Entity Type to `Pod`
2. Keep or Re-apply the Coverage fleet filters`sf_environment:astronomyshop-*`,  `service.name:checkout` 
2. Select one or more of the `checkout-*` pod 
3. Open the metrics list by clicking the **Show Metrics** button.
![metric-explorer](../images/03-sli-podinst.webp)

3. Find or search for `container.cpu.usage`. Read Number of Entities. Write it down as the Coverage / infra number. 
4. (Optional) - Find or search for `k8s.container.ready`. Read the entities count
5. (Optional) - Find or search for `k8s.container.restarts`. Read the entities count.

> [!NOTE]
> Check that the filters are visible on the metrics list page. Sometimes, depending on your browser settings, you may need to reapply them

![metric-explorer](../images/03-population-k8s1.webp)

> [!NOTE]
> `container.cpu.usage` and `k8s.container.*` metrics are computed based on number of containers. So the number of `Entities` displayed can be greater than the selected pod count.
{{% /notice %}}

### 2. Read SLI population on APM service instances

Now that we know how many pods we have for this service (in our example we have 2), let's check to see how many service instances are emitting the `service.request` metrics.

{{% notice title="Exercise" style="green" icon="running" %}}
1. From the Entities tab and **change** Entity type to `Application Performance Monitoring` -> `Service Instance`
2. Keep or Re-apply the Coverage fleet filters `sf_environment:astronomyshop-*`,  `service.name:checkout`
3. Select one or more service instances.
4. Open the metrics list by clicking the **Show Metrics** button. 
![metric-explorer](../images/03-sli-svcinst.webp)
5. Find or search for `service.request` and Read the Population column (in our example, it is 1/2 (50%)). 
6. Write the fraction down. This is the **Performance / SLI number**.
![metric-explorer](../images/03-sli-population.webp)

{{% /notice %}} 

### Identify the mute vs reporting set 

From the exercises above we saw that the `service.request` population was **1/2 or 50%** and the Pod entity count for the `container.cpu.usage` was **2**. This  shows that both instances of the service containers are reporting `container.cpu.usage` metrics but only **1** of them is emitting `service.request` metrics. 

Now, we need to identify which service instance is not instrumented and|or sending the `service.request` metrics. We will do this in the next module.

#### Knowledge Check

Checkout’s SLO uses `service.request`. The APM Service Instance population is **50% (1/2)** and Pod `container.cpu.usage` is **100% (2/2)**. What is the SLO actually measuring?

{{< details summary="Click here to see the answer" >}}
The SLO is only measuring the Latency and success for the **1 pod** that is exporting APM MetricSets. The other **mute pods** still consumes CPU and still serves (or fails) traffic from a Kubernetes’ point of view, but these do not count towards the SLO. 

The SLO can stay green while customers on those pods are affected because those workloads are not measured. That is a clear demonstration of a **coverage gap**.
{{< /details >}}

### What you learned

- How to read Population on `service.request`, `container.cpu.usage`, `k8s.container.ready`, and `k8s.pod.network.io`.
- How a 'healthy' latency SLO can exist even when there are mute pods.
- Why it is important to split **Coverage** (missing telemetry) from **Performance** (SLI on reporting pods).