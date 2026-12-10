---
title: 3. Cloud Control and AI Canvas
weight: 3
---

So far, every step of the investigation has stayed inside Splunk Observability Cloud. Real incidents rarely respect product boundaries. A slow checkout could be caused by the application, but also by the network path between users and the data center, a firewall policy, or the underlying infrastructure. Different teams own each of these, and each team uses a different tool.

**Cisco Cloud Control** and **AI Canvas** are designed to close that gap.

## Cisco Cloud Control

**Cisco Cloud Control** is a unified operations platform that brings Cisco domains, including Splunk, ThousandEyes, Meraki, Intersight, security, and more, into a single experience. You may already have seen it at the start of this workshop. When Observability Cloud is accessed through Cloud Control, it has a light header instead of a dark one.

For Splunk Observability Cloud users, Cloud Control provides:

* **Unified navigation** with single sign-on between Cloud Control and Observability Cloud.
* **Network App Impact**, an application that combines **Splunk APM** service data with **ThousandEyes** network measurements. It helps you see application health and network health side by side.
* **AI-assisted root cause analysis** for alerts. From the **Actions** tab, selecting a supported alert compares the incident window with an earlier healthy period. The analysis then reports whether the evidence is more consistent with a **network issue**, an **application issue**, or an **inconclusive** result.

Think back to the Astronomy Shop: users reported slow checkouts. You proved it was an application problem, an invalid API token in `v350.10`, by working through RUM, APM, and Logs. In Cloud Control, a network engineer could reach the same conclusion from the other direction. The network evidence (DNS, connection time, TLS handshake, latency, loss, and jitter) is unchanged from the healthy baseline, while application errors and latency increased. That points to the application, so the network team can hand the incident to the application team.

## AI Canvas

**AI Canvas** is the workspace inside Cloud Control where people and AI agents investigate together. Instead of one person switching between tools, a canvas brings the relevant data from each domain into a single, shared, live view.

![Cisco Cloud Control AI Canvas with the Assistant conversation on the left and generated widgets from multiple domains on the canvas](../images/ai-canvas.webp)

An investigation in AI Canvas typically looks like this:

1. **Start from a question or an alert.** Ask in plain English, for example *"Why is checkout slow for users in London? Is it the network, the security stack, or the service?"* You can also open a canvas from an alert or episode, so its context is already loaded.
2. **Review the plan.** In reasoning mode, the Canvas agent proposes a troubleshooting plan, including the objective, the approach, and the domains to check. You **revise** or **approve** it before any agent runs.
3. **Agents investigate in parallel.** Specialized agents for each domain, such as network, application, and security, collect evidence at the same time. Splunk data and skills, such as searching Splunk data or explaining results, are available to them.
4. **Results appear as widgets.** Charts, topology maps, tables, and summaries are added to the canvas. You can drill into each one, rearrange it, or export it.
5. **Collaborate and hand off.** Teammates join the same canvas and can see what the agents and other people have done. Findings, decisions, and approved actions stay with the investigation, so nobody has to start over after an escalation or a shift change.

![AI Canvas plan review, with Revise and Approve Plan options before the agents run](../images/ai-canvas-plan.webp)

## Where this is heading

AI Canvas changes the shape of an investigation:

| Traditional investigation | With AI Canvas |
| :--- | :--- |
| Each team investigates in its own tool | One shared workspace across domains |
| Context is lost in chat threads and handoffs | Findings and decisions stay with the investigation |
| People collect the evidence | Agents collect evidence in parallel, and people review and decide |
| A war room of people | A small team plus specialized AI agents |

{{% notice title="Early days" style="warning" icon="seedling" %}}
Cisco Cloud Control and AI Canvas are new and evolving quickly. At the time of writing, they are available to U.S. commercial customers, and the Splunk Observability Cloud integrations are still expanding. Expect the experience, the available agents, and the supported data sources to change. Check the [Splunk Observability Cloud and Cisco Cloud Control documentation](https://help.splunk.com/en/splunk-observability-cloud/splunk-observability-in-cisco-cloud-control/use-splunk-observability-cloud-with-cisco-cloud-control) for the latest information.
{{% /notice %}}

{{< quiz question="In the Astronomy Shop scenario, what would AI-assisted root cause analysis in Cloud Control most likely conclude?" >}}
{{< quiz-option correct=true >}}An application issue, because network measurements stayed at baseline while payment errors increased.{{< /quiz-option >}}
{{< quiz-option >}}A network issue, because checkout was slow.{{< /quiz-option >}}
{{< quiz-option >}}Nothing, because Cloud Control cannot use Splunk APM data.{{< /quiz-option >}}
{{< quiz-feedback >}}
Slowness alone does not tell you where the problem is. Comparing network and application evidence against a healthy baseline shows that the network path was healthy, and the failure was in the payment service.
{{< /quiz-feedback >}}
{{< /quiz >}}
