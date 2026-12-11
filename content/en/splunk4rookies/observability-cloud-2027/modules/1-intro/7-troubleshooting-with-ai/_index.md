---
title: Troubleshooting with AI
linkTitle: 7. Troubleshooting with AI
weight: 7
type: chapter
time: 10 minutes
description: See how the AI Assistant, the AI troubleshooting agent, and Cisco Cloud Control AI Canvas can accelerate the investigation you just completed by hand.
---

{{< persona role="SRE" >}}
{{< persona-situation >}}You found the cause of the payment failure by moving from RUM to APM to Logs. It worked, but it took several steps and some experience to know where to look next.{{< /persona-situation >}}
{{< persona-goal >}}Understand how Splunk AI can do the same investigation faster and where it fits in your incident response process.{{< /persona-goal >}}
{{< /persona >}}

> [!IMPORTANT]
> Everything you have done so far is the foundation for AI-assisted troubleshooting. The AI capabilities in Splunk Observability Cloud work with the **same metrics, traces, and logs** you just explored. The more complete and well-correlated that telemetry is, the better the AI results.

{{< webex chat="Bill Grant" date="Today • 02/01/2027" seenby="RC" >}}
{{< webex-msg from="BG" name="Bill Grant" time="09:58" >}}
Synthetics and the detector look solid — we'll catch this earlier next time. Great work tracking down the invalid API token in `v350.10`, though if it happens again at 3 AM I'd rather we didn't have to click through RUM, APM, and Logs by hand.
{{< /webex-msg >}}
{{< webex-msg me=true time="09:59" >}}
Agreed! Let's see what the AI capabilities in Splunk Observability Cloud would have told us 👍
{{< /webex-msg >}}
{{< /webex >}}

In this section you will look at three levels of AI-assisted troubleshooting:

| Page | Capability | What it does |
| :--- | :--- | :--- |
| **1. AI Assistant** | Conversational investigation | Ask questions in plain English and get answers grounded in your telemetry. |
| **2. AI SRE** | Agentic incident response | Instrument code with AI before it ships, then detect, troubleshoot, and remediate alerts with AI agents that do the first investigation for you. |
| **3. Cloud Control and AI Canvas** | Cross-domain investigation | Bring application, network, infrastructure, and security data into one shared workspace where people and AI agents investigate together. |

{{% notice title="AI feature availability" style="info" icon="robot" %}}
AI features depend on your realm, edition, and organization settings, and they change often. If a feature is not enabled in your workshop organization, your instructor will demonstrate it. AI responses can vary between runs, so your results may not match the screenshots exactly.
{{% /notice %}}
