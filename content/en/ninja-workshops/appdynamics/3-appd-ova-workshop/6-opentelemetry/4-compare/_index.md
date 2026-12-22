---
title: 4. Compare the Two Applications
weight: 4
description: Look at ShopEasy-OTel next to ShopEasy in the Controller.
draft: false
---

After two or three minutes, the Controller's application list has two new entries:

| Application | What it is |
|---|---|
| **ShopEasy-OTel** | ShopEasy's OpenTelemetry data, reported by OTIG |
| **OTIGTelemetry** | OTIG monitoring itself, with one `OTIG` tier |

## Flow map

Open **Applications > ShopEasy-OTel**. The flow map has the same four tiers as **ShopEasy**, the calls between them, and the MySQL databases, all built from OpenTelemetry traces.

![ShopEasy-OTel flow map](images/otel-flow-map.png)

## Business transactions

OTIG names each business transaction after the HTTP route of the first span in the trace, such as `/checkout` or `/api/cart`. Spans without a route, such as scheduled jobs, use the span name.

![ShopEasy-OTel business transactions](images/otel-bts.png)

Compare the list with **ShopEasy > Business Transactions**. The Java agent and OpenTelemetry see the same requests but detect them differently, so the names and the calls per minute don't line up exactly.

## Metrics

Open **Metric Browser** in ShopEasy-OTel and expand **Application Infrastructure Performance > web-store > Custom Metrics**. The `jvm` folder (class loading, garbage collection, CPU) and the `db` folder (database client connections) come from the OpenTelemetry agent. OTIG turns each OpenTelemetry metric name into a Metric Browser path by replacing each `.` with `|`. It drops metrics that have more than one data point per report, which is why the JVM memory metrics aren't there.

## Things to notice

- **Tier type:** the OpenTelemetry tiers register as Node.js agents. That's how OTIG reports to the Controller, whatever language the service is written in.
- **Snapshots:** OTIG's default configuration keeps up to 2 error, 5 slow, and 20 random snapshots per minute.
- **Same traffic, two sources:** both applications are fed by the same shoppers, so a slow checkout shows up in both.
