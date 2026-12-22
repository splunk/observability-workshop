---
title: Send OpenTelemetry to the Controller
linkTitle: 6. OpenTelemetry
weight: 6
archetype: chapter
time: 30 minutes
description: Run the OpenTelemetry Ingestion Gateway (OTIG) on the utility server and switch the ShopEasy agents to dual mode, so the same traffic reports as an AppDynamics application and as an OpenTelemetry application.
draft: false
---

The **OpenTelemetry Ingestion Gateway (OTIG)** is an OpenTelemetry Collector built with an AppDynamics exporter. Applications send it standard OTLP data, and it reports to the Controller the way an agent does: traces become business transactions and snapshots, `service.name` becomes the tier, and the OpenTelemetry metrics show up under **Custom Metrics** in the Metric Browser.

The AppDynamics Java agent can produce OpenTelemetry too. In **dual mode** it keeps reporting to the Controller as usual and also runs the Splunk OpenTelemetry Java agent, which ships inside the AppDynamics agent package. ShopEasy's agents send that OpenTelemetry data to OTIG on the same server.

| Path | Reports as |
|---|---|
| Java agent to the Controller | **ShopEasy**, the application you already have |
| Splunk OpenTelemetry Java agent to OTIG to the Controller | **ShopEasy-OTel**, a second application fed by the same shoppers |

Putting the two side by side shows what an OpenTelemetry-only service looks like in AppDynamics, without instrumenting a second application.

| Step | Where | Why |
|---|---|---|
| [Turn on OTIS v3](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/6-opentelemetry/1-enable-otis-v3/) | Admin console (`admin.jsp`) as `root` | Lets the Controller show OpenTelemetry nodes |
| [Set up OTIG](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/6-opentelemetry/2-set-up-otig/) | Utility server | Downloads OTIG and points it at your Controller |
| [Turn on dual mode](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/6-opentelemetry/3-dual-mode/) | Utility server | Restarts ShopEasy with OTIG and the agents in dual mode |
| [Compare the two applications](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/6-opentelemetry/4-compare/) | Controller UI | Looks at ShopEasy-OTel next to ShopEasy |
