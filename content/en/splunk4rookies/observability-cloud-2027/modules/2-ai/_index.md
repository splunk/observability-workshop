---
title: "Agent Observability: the $3,599 kids' telescope"
weight: 2
hidden: true
layout: chapter
time: 15 minutes
authors: ["Pieter Hagen"]
description: Support says a customer got a bad telescope recommendation for an 11-year-old. Ask the same question, then use Splunk Agent Observability to see the prompt, tool call, and answer.
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/2-ai/
params:
  images:
    - images/ai.webp
---

{{< presenter >}}
Before this module:

* On the shop **`/Feature`** page, **turn payment errors off**. Set **paymentFailure** to **0%** (disabled). Disable the other fault demos as well (**paymentUnreachable**, **promoDiscountBug**, and so on). Leave **aiRunawayAgent** off. Wait a couple of minutes so the APM map is no longer red from the intro 50% checkout flag. Restore **paymentFailure = 50%** only when you leave this module for Intro / DEM / logs.
* Confirm **Agent Observability → All projects** shows a project named after the workshop instance (`deployment.environment` / Splunk Show instance). Open stream **Astronomy-Shop**. Loadgen already chats; students do not need a green `/prompt` rate to start. If a student’s list stays empty after refresh, SAO export on `agent` / `chatbot` / `mcp` may not be enabled. MCP transport spans are optional; students only need the tool span and LLM span.
* Org access token needs **`agent_observability_user`**. Share the custom LLM integration **`lite-llm-integration`** (Viewer) with that token if you want **Context Adherence** scores. Context Adherence is groundedness (did the model stay in the tool context?), not “wrong gift.” If the tool returned Optical Tube and the model repeated it, a **high** score is expected. Blank scores are fine for this lab.
* Students open the assistant with the shop header **Chat** link or `{shop}/chatbot/`. Exercise order: **9-year-old** (Explorascope) → **11-year-old** (Optical Tube, the ticket) → optional **15-year-old** (Starsense) after the quiz. Exact sample-button strings only. Replay-only VCR: other wording has no cassette row and `/prompt` 500s. Do not call this “scripted fake AI” — it is a **recording of a real model session**, played back so the class sees prompt → tool → answer without spending tokens. Product-page **Ask AI** chips are DXA, not this module.
* Chatbot screenshots in this module are from `https://workshop.splunko11y.com/chatbot/`. Replace **`images/apm-assistant-services.webp`** with a clean APM map (paymentFailure off) that shows **chatbot**, **agent**, and **mcp**. Agent Observability UI shots still need a logged-in session in the **Observability Workshop** org (project **workshop**, stream **Astronomy-Shop**). Do not reuse the ninja healthcare-assistant images.
{{< /presenter >}}

{{< persona role="Shop support engineer" >}}
{{< persona-situation >}}Customer support says a shopper asked the Astronomy Shop assistant for a telescope for an 11-year-old and got a bad recommendation. You need to see what the assistant actually did.{{< /persona-situation >}}
{{< persona-goal >}}Ask the same 11-year-old question, then open that conversation in Agent Observability and read the prompt, the tool, and the answer.{{< /persona-goal >}}
{{< /persona >}}

The Astronomy Shop has a **chat assistant**. A customer types a question; the **chatbot** sends it to the **agent**; the agent can call **shop tools**. For this class, the model's reply is a **recording of a real session** we captured once — same prompt, tool call, and answer you would see live, without spending tokens.

{{< webex chat="Pieter Hagen" date="Today • 02/01/2027" seenby="RC" >}}
{{< webex-msg from="PH" name="Pieter Hagen" time="10:12" color="#571bc0" >}}
Support says the shop assistant recommended the wrong telescope for an 11-year-old. Can you ask it the same question and open Agent Observability so we can see what it actually called?
{{< /webex-msg >}}

{{< webex-msg me=true time="10:12" >}}
On it. I'll ask the shop assistant the same 11-year-old question, then open Agent Observability and find that chat so we can see the prompt, the tool it called, and the answer. 👍
{{< /webex-msg >}}
{{< /webex >}}

In the Introduction you used **AI Assistant** to ask questions about telemetry, and **APM** to see if a service was failing. This module adds a third view:

| AI Assistant | APM | Agent Observability |
| :-------: | :------: | :----: |
| _**What does the telemetry say?**_ | _**Is the service healthy?**_ | _**What did the agent do?**_ |

* **AI Assistant** (Introduction) answers questions *about* your metrics, traces, and logs. It is not this shop chat.
* **APM** still shows **chatbot**, **agent**, and **mcp** as circles on the map. A healthy map does not tell you what the assistant recommended.

![service map with chatbot, agent, and mcp](images/apm-process-flow.webp)

* **Splunk Agent Observability** shows the conversation: the user prompt, the model, the tools, the tokens, and the answer.

## What you will do

In about **15 minutes** you will:

- Verify the shop assistant: a **9-year-old** should look reasonable, then ask for an **11-year-old** and see if that one makes sense.
- Open **Agent Observability** for this workshop (project = your instance, stream = **Astronomy-Shop**).
- Read that conversation: prompt → LLM → `get_telescope_for_age` → answer.
- Contrast that view with APM, so you know when to use which.
