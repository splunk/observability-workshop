---
title: 2. AI SRE
weight: 2
---

The AI Assistant answers the questions you ask.

**AI SRE** goes further. It is an *agentic* experience in Splunk Observability Cloud that starts working as soon as there is a problem, across the whole incident lifecycle:

| Stage | What it does |
| :--- | :--- |
| **Instrumentation**      | **Is my code ready for observability?** Provides expert-level telemetry to make code born observable. |
| **Detection** | **Will I be alerted to the right problem?** One incident, instead of an alert storm with zero detectors to build. |
| **Troubleshoot** | **What is the root cause?** Provides evidence-backed root cause on any alert. |
| **Remediation** | **What is the right fix?** Human-in the loop fixes you approve to code and infrastructure. |

Throughout, the **AI Assistant** is available for follow-up questions, and the **Splunk MCP Server** lets you bring the same observability data into your own AI agents and tools.

Let's go through a few of these in more detail.

## The AI Instrumentation agent

Everything you investigated in this workshop worked because the Astronomy Shop was already well instrumented. In real life, a lot of code reaches production without enough telemetry, and AI-generated code is no exception. The instrumentation agent makes sure code is *born observable*, before it ships.

The instrumentation agent is delivered through **Splunk Observability Studio**, a free, open-source extension for VS Code, Cursor, Kiro, and Windsurf. It gives your AI coding agent (such as Claude Code, Codex, Cursor, Kiro, or GitHub Copilot) a repeatable OpenTelemetry workflow:

1. **Audit**: `/otel-audit` scans a service for observability gaps without changing any code, and produces a report of findings in priority order. You choose which findings to fix.
2. **Instrument**: `/otel-instrument` adds the OpenTelemetry instrumentation for the findings you selected, such as auto-instrumentation, custom spans, metrics, and logs.
3. **Verify**: `/otel-verify` runs the service and proves that the new telemetry is actually emitted, instead of assuming it is.

![OpenTelemetry audit report for a Go service, listing findings in priority order with a Select option on each](../images/ai-sre-instrumentation-audit.webp)

Each run ends with a report showing what changed, how it improves observability, and the telemetry that proves it:

![OpenTelemetry instrumentation report showing the selected finding, what changed, and verified telemetry proof](../images/ai-sre-instrumentation-verify.webp)

Observability Studio also runs a local telemetry explorer inside your editor, so you can inspect traces, metrics, and logs and validate them against OpenTelemetry semantic conventions before anything is deployed. When you're ready, more skills turn the audit into detectors and dashboards for Splunk Observability Cloud.

## The AI Troubleshooting agent

Imagine the payment failure you just investigated had triggered an alert at 3 AM. With the AI troubleshooting agent, the first round of investigation is already done by the time the on-call engineer opens the alert. You can open the alert from an external notification, such as email or Slack, or from the **Alerts** page.

Here we can see:

* **Alert summary**: the signal that fired, and the detector and rule behind it. (In this example, notice this alert is part of an incident, that brings together many alerts together.)
* **Root cause**: an AI-generated summary of the most likely cause and suggested next steps
* Charts that show the details of when the alert fired (one or more) over time
and below that there are even more details like an **Impact summary** (what is the scope of the impact), **Troubleshooting tools** (links to the detector and other related content), and more.

![Alert Overview tab showing the impact summary and AI-generated root cause for a payment failure](../images/ai-sre-troubleshooting-agent.webp)

From here we can follow the suggested action to address the issue.

## The AI Remediation agent

For some types alerts, a remediation agent can provide specific steps for a human to run, share output, all the way to resolution.

Here's an example of using a remediation agent to resolve an image pull backoff issue:

![Kubernetes image pull backoff issue that is being remediated](../images/ai-sre-remediation-agent.webp)

## Beyond the UI: MCP and agents

Not every investigation starts in a browser. The **Splunk MCP Server** exposes Observability Cloud data, such as APM environments, services, traces, and metrics, to any MCP-compatible AI client. In the example below, an engineer asks what is happening in the `pizza-time` environment. The assistant identifies failed payment requests as the likely cause of checkout errors in the storefront.

![An AI client reports payment failures and a storefront checkout alert alongside the APM service map for pizza-time](../images/ai-sre-mcp.webp)
