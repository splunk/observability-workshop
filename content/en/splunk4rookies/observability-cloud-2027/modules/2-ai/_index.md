---
title: What did the shop assistant do?
weight: 2
layout: chapter
time: 15 minutes
authors: ["Pieter Hagen"]
description: Open the Astronomy Shop chatbot, then use Splunk Agent Observability to see the prompt, tool calls, and answer for one conversation.
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/2-ai/
params:
  images:
    - images/ai.webp
---

{{< presenter >}}
Before this module:

* Confirm **Agent Observability → All projects** shows a project named after the workshop instance (`deployment.environment` / Splunk Show instance). Open stream **Astronomy-Shop**. You should already see conversations from loadgen; students do not need a green `/prompt` rate to start.
* Leave **aiRunawayAgent** off. Leave **paymentFailure** at 50% (intro checkout story). A Place Order error modal is checkout, not the chatbot.
* This is **not** the product-page **Ask AI** chips (those belong to DXA). Students must use `{shop}/chatbot/`.
* Chatbot screenshots in this module are from `https://workshop.splunko11y.com/chatbot/`. Agent Observability UI shots still need a logged-in session in the **Observability Workshop** org (project **workshop**, stream **Astronomy-Shop**). Do not reuse the ninja healthcare-assistant images.
{{< /presenter >}}

{{< persona role="Shop support engineer" >}}
{{< persona-situation >}}A customer says the Astronomy Shop assistant recommended the wrong product. Checkout errors are a different ticket. You need to see what the assistant actually did.{{< /persona-situation >}}
{{< persona-goal >}}Ask the shop assistant one question, then open that conversation in Agent Observability and read the prompt, tools, and answer.{{< /persona-goal >}}
{{< /persona >}}

The Astronomy Shop has a **chat assistant**. It is not the payment service, and it is not the product-page Ask AI widget. A customer types a question; the **chatbot** sends it to the **agent**; the agent may call **MCP tools** (list products, ads, cart, checkout) against the real shop APIs; the model answer is replayed from a cassette so this class does not call a paid LLM.

**APM** still shows those services as circles on the map. **Splunk Agent Observability** shows the conversation: the user prompt, the model, the tools, the tokens, and the answer.

{{< webex chat="Pieter Hagen" date="Today • 02/01/2027" seenby="RC" >}}
{{< webex-msg from="PH" name="Pieter Hagen" time="10:12" color="#571bc0" >}}
Support says the shop assistant told someone the wrong catalog. Payment is still the 50% checkout flag — don't chase that. Can you open Agent Observability and see what the assistant actually called?
{{< /webex-msg >}}

{{< webex-msg me=true time="10:12" >}}
On it. I'll ask it for the product list first so we have a known conversation, then open the stream. 👍
{{< /webex-msg >}}
{{< /webex >}}

## What you will do

In about **15 minutes** you will:

- Ask the shop assistant a cassette-safe question and get a product list back.
- Open **Agent Observability** for this workshop (project = your instance, stream = **Astronomy-Shop**).
- Read one conversation: prompt → LLM → tool → answer.
- Contrast that view with APM, so you know when to use which.

{{% notice title="This is not the AI Assistant" style="info" %}}
This module uses **Splunk Agent Observability** (conversations, prompts, tool calls). It is not the in-product AI Assistant / troubleshooting agent in the right-hand toolbar.
{{% /notice %}}
