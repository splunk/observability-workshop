---
title: 3. APM vs Agent Observability
weight: 3
---

The assistant used **chatbot**, **agent**, and **mcp**. Those services can look healthy on the map while a single chat is still a bad recommendation. Same platform, different question.

{{% exercise title="Same request, two views" %}}

Keep the 11-year-old conversation open in Agent Observability. In another tab, open **APM** → **Explore** and filter to this workshop environment.

Look for services named **chatbot**, **agent**, and **mcp**. You do not need a red circle. A healthy assistant still shows up as traffic. The Optical Tube answer was a successful `/prompt`, not an error rate.

{{< quiz question="You already know the 11-year-old answer looks off. Where do you go to see why?" >}}
{{< quiz-option correct=true >}}Agent Observability — prompt, tool, and answer for that chat.{{< /quiz-option >}}
{{< quiz-option >}}The APM service map — to see if chatbot, agent, or mcp is down.{{< /quiz-option >}}
{{< quiz-option >}}Either one. They show the same thing.{{< /quiz-option >}}
{{< quiz-feedback >}}
APM tells you if a service is slow or failing. Agent Observability tells you what happened in the chat. The 11-year-old ticket needs the second view.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

| Question | Use |
| --- | --- |
| Is chatbot / agent / mcp down or slow? | **APM** (service map, `/prompt` errors, latency) |
| What did the user ask, which tool ran, what did the model return? | **Agent Observability** |
| Did shoppers use product-page Ask AI? | **DXA** / RUM (later module) |

## What you learned

* Support’s 11-year-old ticket is a **bad recommendation**, not a down service.
* The assistant is chatbot → agent → `get_telescope_for_age`. Age 11 falls through to the Optical Tube Assembly.
* Agent Observability is the conversation view: prompt, LLM, tools, tokens, answer (and quality scores when they are enabled).
* APM remains the service view. You will use both.

Runtime guardrails and custom evaluators are a longer **Agent Observability** workshop. You now know where to look for a real Astronomy Shop chat.

{{< pager prev="/en/splunk4rookies/observability-cloud-2027/modules/" prevLabel="Back to Lessons" >}}
