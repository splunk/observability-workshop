---
title: What Else Is Possible?
linkTitle: 8. What Else Is Possible?
weight: 8
type: chapter
time: 5 minutes
description: A quick tour of the Splunk Observability Cloud capabilities this workshop didn't cover, from Agent Observability to Database Monitoring and Application Security.
---

In one hour you followed a single problem from the browser to a line in a log file using **RUM**, **APM**, **Logs**, **Synthetics**, and **AI**. That is only part of what Splunk Observability Cloud can do. Here is a quick tour of the rest. Where a hands-on workshop exists, it is linked so you can continue learning.

## Agent Observability

More applications now include **AI agents** that call LLMs, use tools, and make decisions on their own. These agents fail in new ways: wrong answers, runaway token costs, slow tool calls, and prompt injection. **Splunk Agent Observability** helps you see inside agentic and GenAI applications:

* Trace every agent session, LLM call, and tool call.
* Track latency, errors, and **token usage and cost**.
* Evaluate response **quality**, for example for hallucinations, relevance, and toxicity.
* Surface **security and privacy risks**, such as prompt injection or sensitive data exposure.

**AI Infrastructure Monitoring** complements this by monitoring the LLM services, model-serving platforms, vector databases, and GPUs your AI applications depend on.

➡️ Try it: [Splunk Agent Observability in Observability Cloud](/ninja-workshops/ai/5-splunk-agent-observability-o11y-cloud/)

## Database Monitoring

When APM shows a slow database call, **Database Monitoring** shows you *why*. It connects application traces to the queries they run, so you can:

* Find the most expensive and slowest queries across your database platforms.
* Inspect **execution plans** to understand how a query actually runs.
* Correlate database load with the services and endpoints that cause it.
* Use the **AI Assistant** to summarize queries and recommend optimizations.

## Application Security (Secure Application)

The same instrumentation that powers APM can also protect your applications. **Splunk Secure Application** detects **runtime vulnerabilities** in the libraries your services actually load and run. It also detects **attacks** against them as they happen. You can:

* Prioritize vulnerabilities by real runtime exposure, not just a CVE score.
* See which services and environments are affected.
* Investigate detected attacks alongside the related traces.
* Ask the AI Assistant to assess the risk of upgrading a vulnerable library.

➡️ Try it: [Application Security](/splunk4rookies/observability-cloud-2027/modules/8-secure-application/)

## Digital Experience Analytics and Business Journeys

**RUM** tells you how the application performs. **Digital Experience Analytics (DXA)** tells you how users *behave*: where they get frustrated, which features they adopt, and where they drop out of a conversion funnel. No code changes are needed. **Business Journeys** connect technical telemetry to multi-step business processes, such as browse → cart → checkout, so you can measure the business impact of a technical problem.

➡️ Try it: [Digital Experience Analytics](/splunk4rookies/observability-cloud-2027/modules/9-dxa/)

## Infrastructure and Kubernetes Monitoring

The Astronomy Shop runs on Kubernetes, and every host, node, pod, and container sends metrics. **Infrastructure Monitoring** gives you real-time navigators and dashboards for cloud services, Kubernetes, hosts, and hundreds of integrations. It also includes proactive Kubernetes troubleshooting and **AutoDetect** detectors that alert on common problems with no setup.

## Metrics, Detectors, and SLOs

Splunk Observability Cloud is built on a real-time streaming metrics engine. **Metric Explorer** and **SignalFlow** let you analyze any metric. **Detectors** alert on static thresholds, sudden changes, or historical anomalies. **Service Level Objectives (SLOs)** track reliability against the targets that matter to your users.

➡️ Try it: [Validate coverage before the SLO](/splunk4rookies/observability-cloud-2027/modules/10-metric-explorer/)

## Network Visibility

With **ThousandEyes** integration, synthetic tests can include the network path from user locations to your application. Combined with **Cisco Cloud Control**, you can tell whether a problem is in the network or in the application, as you saw in the previous section.

## Incident Response

Detector notifications, **Incidents**, and incident notification rules route alerts to the right people through **Splunk On-Call**, Slack, Microsoft Teams, ServiceNow, webhooks, and more. **AI SRE** then gives responders a head start on root cause.

## Instrumentation with OpenTelemetry and Observability Studio

Everything in this workshop is built on **OpenTelemetry**, the open standard for metrics, traces, and logs. The **Splunk Distribution of the OpenTelemetry Collector** and zero-code instrumentation get data flowing quickly. **Splunk Observability Studio** brings instrumentation, verification, dashboards, and detectors into your IDE with the help of AI.

## And more...

* **Profiling**: find the exact lines of code that consume CPU and memory.
* **Usage Analytics**: understand and optimize metric cardinality and cost.
* **Dashboards** for every team, including built-in dashboards for popular technologies.
* **Splunk Platform integration**: Log Observer Connect, Related Content, and unified identity with Splunk Cloud Platform and Splunk Enterprise.
* **Splunk MCP Server**: bring observability data into your own AI agents and tools.

{{% notice title="Keep exploring" style="info" icon="compass" %}}
Browse all the [Splunk4Rookies Observability Cloud modules](/splunk4rookies/observability-cloud-2027/modules/) to choose your next workshop. You can also visit the [Splunk Observability Cloud documentation](https://help.splunk.com/en/splunk-observability-cloud/get-started/splunk-observability-cloud-overview/splunk-observability-cloud-overview) to learn more.
{{% /notice %}}
