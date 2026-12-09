---
title: Validate coverage before the SLO
linkTitle: Don’t SLO a lie
weight: 10
time: 60 minutes
authors: ["Diana Omuoyo"]
description: Validate a service SLO and split mute entities from reporting ones using Metric Explorer in Splunk Observability Cloud.
aliases:
  - /observability-cloud-2027/10-metric-explorer/
  - /o11y-rookies-26/10-metric-explorer/
  - /splunk4rookies/o11y-rookies-26/modules/10-metric-explorer/
product:
  - ["O11Y", "Observability Cloud", "pink"]
  - ["APM", "Application Monitoring", "indigo"]
  - ["Metrics", "Metric Explorer", "orange"]
params:
  images:
    - images/metric-showcase.webp
---

This workshop is a single story that aims to showcase how: **a latency SLO can look green while part of the fleet never emitted the SLI.** 

We will use Splunk Metric Explorer to check & review related entities to find relevant metrics, then build two Observability Cloud tracks with charts, detectors, a dashboard, and an SLO:-
- Track 1: Coverage (telemetry completeness) 
- Track 2: Performance (SLI on the reporting population)

This workshop is suitable for SREs, application owners, and platform teams.

## Setting the scene

Checkout has a 99.9% latency SLO. It has not breached in weeks. App owners are proud. SRE is uneasy: a few pods were “weird” after the last deploy, and APM traces for those pods are thin.

> [!NOTE]
> This workshop will help us answer the **Question:** "If only some pods emit `service.request` metrics, whose latency is the SLO measuring?" in Splunk Observability Cloud.

## Overview

This workshop will cover the following activities:

- **Select the fleet**: Focus on `checkout` entities.
- **Check coverage**: Read population % for `service.request` vs `container.cpu.usage`.
- **Map relationships**: Find `cpu.utilization` and `memory.utilization` on the related host.
- **Validate metrics**: Plot both tracks on the Metrics clipboard.
- **Coverage detectors**: Heartbeat on signals that should be 100% covered.
- **Build Assets**: Chart, detector, dashboard, and SLO only on the reporting population.

## Metric Roster

We will use these metric names that Splunk Observability Cloud receives from the Splunk Distribution of the OpenTelemetry Collector and Splunk APM for the Astronomy Shop.

| Metric Type | Metric name | Typical Entity |
|------------------|-------------|----------------|
| Throughput | `service.request` (rollup **count**) | APM Service / Service Instance |
| Latency | `service.request` (rollup **percentile 99**) | APM service / service Instance |
| Errors | `service.request` filtered `sf_error:True` (count) | APM Service / Service Instance |
| Container CPU | `container.cpu.utilization` | Kubernetes Container / Pod |
| Container Ready | `k8s.container.ready` | Kubernetes Container |
| Restarts | `k8s.container.restarts` | Kubernetes Container |
| Pod Network | `k8s.pod.network.io` | Kubernetes Pod |
| Pod Network Errors | `k8s.pod.network.errors` | Kubernetes Pod |
| Host CPU | `cpu.utilization` | Host / Node |
| Host Memory | `memory.utilization` | Host / Node |
| Host Disk | `disk.summary_utilization` | Host / Node |
| Host Network | `network.total` | Host / Node |
| Node Ready | `k8s.node.condition_ready` | Kubernetes Node |
| Deployment Health | `k8s.deployment.available` vs `k8s.deployment.desired` | Kubernetes Deployment |

> [!NOTE]
> Depending on the available datasets for the workshop - If `checkout` is fully covered (every bar 100%), we may add `frontend` or `paymentservice` pods to the selection so population is uneven.