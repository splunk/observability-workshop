---
title: 3. APM vs Agent Observability
weight: 3
---

The assistant used **chatbot**, **agent**, and **mcp**. Those services can look healthy on the map while a single chat is still a bad recommendation. Same platform, different question.

{{% notice title="Info" style="info" %}}
In Splunk Observability Cloud, the **prompt, tool result, and answer** show on **Agent Observability** pages. They do **not** show on **APM** traces. An APM waterfall can tell you `/prompt` succeeded; it will not show that age 11 missed every catalog band.
{{% /notice %}}

{{% exercise title="Same request, two views" %}}

Keep the 11-year-old conversation open in Agent Observability. In another tab, open **APM** → **Explore** and filter to this workshop environment.

Look for services named **chatbot**, **agent**, and **mcp**. You do not need a red circle. A healthy assistant still shows up as traffic. The Optical Tube answer was a successful `/prompt`, not an error rate.

If you open an APM trace for **agent** or **mcp**, the call can look fine. You still will not see the tool JSON: bands **0–10**, **12–15**, **16–20**, and **11** falling through to Optical Tube. That lived on the **tool span** in Agent Observability.

{{< quiz question="You already know the 11-year-old answer looks off. Where do you go to see why?" >}}
{{< quiz-option correct=true >}}Agent Observability — prompt, tool, and answer for that chat.{{< /quiz-option >}}
{{< quiz-option >}}The APM service map — to see if chatbot, agent, or mcp is down.{{< /quiz-option >}}
{{< quiz-option >}}Either one. They show the same thing.{{< /quiz-option >}}
{{< quiz-feedback >}}
**Agent Observability — prompt, tool, and answer for that chat.**
APM tells you if a service is slow or failing. Agent Observability is where you read that the age bands skip 11. The 11-year-old ticket needs that second view.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

| Question | Use |
| --- | --- |
| Is chatbot / agent / mcp down or slow? | **APM** (service map, `/prompt` errors, latency) |
| What did the user ask, which tool ran, what did the model return? | **Agent Observability** |
| Did shoppers use product-page Ask AI? | Later module (**DXA** / RUM) — not this lab |

## What you learned

* Support’s 11-year-old ticket is a **bad recommendation**, not a down service.
* `get_telescope_for_age` covers **0–10**, **12–15**, and **16–20**. Age **11** matches none of those, so the tool fell through to **Optical Tube Assembly** at **$3,599**. The LLM repeated that result.
* **Agent Observability** is the conversation view: prompt, tool, answer. **APM** is the service view. You will use both.

If you need a deeper look at Agent Observability, the [Splunk Agent Observability in Observability Cloud](/ninja-workshops/ai/5-splunk-agent-observability-o11y-cloud/) workshop is for you.

{{< pager prev="/en/splunk4rookies/observability-cloud-2027/modules/" prevLabel="Back to Lessons" >}}
