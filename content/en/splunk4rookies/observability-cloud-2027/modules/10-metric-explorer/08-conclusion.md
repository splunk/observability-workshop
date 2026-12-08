---
title: 8. Conclusion
weight: 8
---

## Workshop recap

We started by selecting **checkout pods**, read **Population** on real signals, walked **Relationships** to the host, validated on the **clipboard**, then split Observability Cloud into two tracks.

> *"Validate coverage before the SLO. Coverage detectors page missing telemetry. Performance detectors and the SLO apply only to pods that emit `service.request`."*

### What you built

| Track | Metrics | Asset |
|-------|---------|--------|
| **Fleet** | Checkout pods in `astronomy-shop-*` | Entity multi-select + shareable Explorer URL |
| **Coverage** | `container.cpu.utilization`, `k8s.container.ready` | Heartbeat detectors 15 / 30 / 60 min |
| **Related host** | `cpu.utilization`, `memory.utilization`, `disk.summary_utilization`, `network.total` | Charts on the coverage-and-performance dashboard |
| **Performance** | `service.request` (p99, count, `sf_error:True`) | Chart, detector, dashboard, SLO scoped to the reporting population |

### Module summary

| Module | Action category | Capability |
|--------|-----------------|------------|
| **Getting Started** | Access | Metric Explorer, roster of exported names |
| **Select the Fleet** | Entity discovery | Kubernetes pods, `sf_service:checkout` |
| **Prove Coverage** | Population | `service.request` vs `container.cpu.utilization` |
| **Walk Relationships** | Blast radius | Host `cpu.utilization` via related node, Make current |
| **Validate on the Clipboard** | Proof | 24 hours, Show Inactive, URL as runbook |
| **Coverage Detectors** | Missing-telemetry alerting | Heartbeat on `container.cpu.utilization` |
| **Performance Path** | Charts, detectors, dashboard, SLO | `service.request` scoped to reporting pods |

{{% notice title="CONGRATULATIONS" style="info" %}}
Thank you for completing Validate coverage before the SLO — Metric Explorer showcase (60 minutes).
{{% /notice %}}
