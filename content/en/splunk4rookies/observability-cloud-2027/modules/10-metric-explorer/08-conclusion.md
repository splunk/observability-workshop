---
title: 8. Conclusion
weight: 8
---

## Workshop recap

We started by selecting **checkout pods**, read **Population** on real signals, mapped **Relationships** to the pod, validated on the **clipboard**, then split reporting into two tracks.

We also noted some important factors that drive effective reporting...
> *"First start with Validating coverage before defining the SLO. Coverage detectors are useful when we have missing telemetry. Performance detectors and the SLO apply only to pods that emit `service.request`."*

### What you built

| Track | Metrics | Asset |
|-------|---------|--------|
| **Fleet** | Checkout pods in `astronomy-shop-*` | Entity multi-select + shareable Explorer URL |
| **Coverage** | `container.cpu.usage`, `k8s.container.ready` | Heartbeat detectors 15 / 30 / 60 min |
| **Related host** | `cpu.utilization` | Charts on the coverage-and-performance dashboard |
| **Performance** | `service.request` (p99, count, `sf_error:True`) | Chart, detector, dashboard, SLO scoped to the reporting population |

{{% notice title="CONGRATULATIONS" style="info" %}}
Thank you for completing Validate coverage before the SLO - A Splunk Onbservability Cloud Metric Explorer showcase workshop.
{{% /notice %}}
