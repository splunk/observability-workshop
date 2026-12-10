---
title: 2. AI SRE
weight: 2
---

The AI Assistant answers the questions you ask. **AI SRE** goes further. It is an *agentic* experience in Splunk Observability Cloud that starts working as soon as there is a problem, across the whole incident lifecycle:

| Stage | What AI SRE does |
| :--- | :--- |
| **Detect** | Deploys anomaly detection and prebuilt alerts shortly after data arrives, maps dependencies, and groups related alerts so you aren't flooded with notifications. |
| **Troubleshoot** | The **AI troubleshooting agent** analyzes the related telemetry when you open an alert. It tests several hypotheses and returns the most likely root cause, with a confidence level and the supporting evidence. |
| **Remediate** | An **AI remediation plan** guides you step by step through fixing the problem, while you stay in control of every action. |

Throughout, the **AI Assistant** is available for follow-up questions, and the **Splunk MCP Server** lets you bring the same observability data into your own AI agents and tools.

## The AI troubleshooting agent

Imagine the payment failure you just investigated had triggered an alert at 3 AM. With the AI troubleshooting agent, the first round of investigation is already done by the time the on-call engineer opens the alert. You can open the alert from an external notification, such as email or Slack, or from the **Alerts** page.

The alert page has three tabs.

### Overview

The **Overview** tab summarizes the alert and its impact:

* **Triggered alert**: the signal that fired, and the detector and rule behind it.
* **Impact summary**: the *blast radius*, meaning which services and business workflows are affected.
* **Root cause**: an AI-generated summary of the most likely cause, with a **Review root causes** button.

![Alert Overview tab showing the impact summary and AI-generated root cause for a payment failure](../images/rca-overview.webp)

The screenshot above comes from the same OpenTelemetry demo application as the Astronomy Shop. Here, the payment service is unreachable because of a name resolution error. The agent has traced the checkout errors back to the `PaymentService/Charge` operation, which fails for 100% of requests.

### Root Cause Analysis

The **Root Cause Analysis** tab lists the suspected root causes. Each one has a **confidence level** based on how much evidence supports it, along with AI insights from **traces**, **logs**, and **dependencies**. Links in each finding take you directly to the relevant trace, service, or Kubernetes object, so you can confirm the conclusion yourself.

![Root Cause Analysis tab with a high-confidence root cause and supporting trace evidence](../images/rca-root-cause.webp)

The agent is integrated with the **AI Assistant**. While the analysis runs, the Assistant panel shows each step: gathering incident data, relating evidence to entities, building log searches, and so on. Analysis can take a few minutes. It keeps running if you leave the page, and the results are waiting when you come back.

### Evidence

The **Evidence** tab collects the relevant logs, exemplar traces, APM services, and other signals the agent used. This is the same evidence you gathered manually earlier in the workshop, in one place.

## The AI remediation plan

For supported alerts, currently Kubernetes-related alerts, select **View AI-generated action plan** below a suspected root cause. The action plan shows a graph of the hypotheses to test and the steps to take, for example *Analyze pod status* → *Image registry* → *Security permissions* → *Resolution validation*.

For each step, the plan:

1. Explains what to check and why.
2. Provides a command, such as a `kubectl` command, for you to copy and run.
3. Asks you to submit the output so it can decide what to do next.

You mark each step as complete, or undo it, and receive a summary of your actions at the end. **The agent never runs commands in your environment.** A human stays in the loop for every action.

![AI-generated action plan showing a remediation graph and the next command to run](../images/rca-action-plan.webp)

## Beyond the UI: MCP and agents

Not every investigation starts in a browser. The **Splunk MCP Server** exposes Observability Cloud data, such as APM environments, services, traces, and metrics, to any MCP-compatible AI client. For example, an engineer can ask their IDE assistant *"Which services are unhealthy in the production environment?"* and get an answer based on live telemetry.

![An AI client using the Splunk MCP Server to list APM environments and service health](../images/ai-sre-mcp.webp)

Splunk is also extending AI SRE from diagnosis to code-level fixes. When the root cause is in the code, a remediation agent in **Splunk Observability Studio** can propose a staged fix and open a pull request for review. At the time of writing, this capability is in alpha.

{{% notice title="Making AI SRE more effective" style="info" icon="lightbulb" %}}
The agent depends on the quality of your telemetry. It works best when:

* Alerts include standard dimensions such as `service.name` and `deployment.environment`, or the Kubernetes cluster, namespace, and workload.
* Logs include the same fields, plus `trace_id` and `span_id`, so they can be connected to the affected service.
* Spans carry infrastructure tags, such as the Kubernetes pod and node, so service symptoms can be linked to the underlying infrastructure.

This is why the OpenTelemetry instrumentation and **Related Content** you used earlier matter so much.
{{% /notice %}}
