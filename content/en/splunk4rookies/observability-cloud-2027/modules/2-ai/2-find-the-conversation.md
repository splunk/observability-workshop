---
title: 2. Find the conversation
weight: 2
---

Agent Observability groups chats by **project** and **agent stream**. In this workshop:

* **Project** = your Splunk Show / shop instance (the same value as `deployment.environment`).
* **Stream** = **Astronomy-Shop** on every demo.

Your instructor will confirm the project name if the left nav is busy.

{{% exercise title="Open one products conversation" %}}

1. In Splunk Observability Cloud, open the left-hand menu → **Agent Observability** → **All projects**.
2. Select the project that matches **your workshop instance**.
3. Select the agent stream **Astronomy-Shop**.
4. You should see a list of recent conversations (yours plus loadgen). Open one whose prompt is about **products** / the catalog.

{{% notice title="No traces yet?" style="note" %}}
Wait a minute and refresh. Loadgen asks the chatbot on a cycle; your own `/chatbot/` question should appear shortly after you sent it. If the list is empty, tell the instructor — SAO export on `agent` / `chatbot` / `mcp` may not be enabled in this instance.
{{% /notice %}}

5. Expand the span tree. You are looking for a single request that contains:

   * the **user prompt** (show all available products),
   * an **LLM** span (model input/output, tokens, latency),
   * a **tool** span such as `list_products` or `get_ads`,
   * the **assistant answer** (the product table you saw in the UI).

6. Select the LLM span and confirm you can read **input**, **output**, **token counts**, and **latency**. That is the “why did it say that?” view.
7. Optional: open the **Trace graph** tab for a step-by-step picture of the same interaction.

{{< quiz question="What are you looking at in this list?" >}}
{{< quiz-option correct=true >}}One chat (or loadgen chat) at a time: prompt, tools, and answer.{{< /quiz-option >}}
{{< quiz-option >}}The payment service error rate from the intro.{{< /quiz-option >}}
{{< quiz-option >}}RUM session replay of the product-page Ask AI chips.{{< /quiz-option >}}
{{< quiz-feedback >}}
Agent Observability is **conversation-centric**. Payment errors stay in APM. Product-page Ask AI stays in DXA / RUM.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

If the tool span is missing but the LLM span is there, you still have the prompt and the answer — enough to tell support what the assistant returned. MCP transport spans are a deeper instrumentation topic; you do not need them for this exercise.
