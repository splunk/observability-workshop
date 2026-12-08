---
title: 3. APM vs Agent Observability
weight: 3
---

You already used **APM** in the introduction to find the red **payment** circle. The assistant uses other services. Same platform, different question.

{{% exercise title="Same request, two views" %}}

Keep the conversation from the previous page open in Agent Observability. In another tab, open **APM** → **Explore** and filter to this workshop environment.

Look for services named **chatbot**, **agent**, and **mcp**. You do not need a red circle. A healthy assistant still shows up as traffic.

{{< quiz question="When do you open Agent Observability instead of the APM service map?" >}}
{{< quiz-option correct=true >}}When you need the prompt, the tools the assistant called, and the answer it gave.{{< /quiz-option >}}
{{< quiz-option >}}When payment is failing at 50% and you need the charge error.{{< /quiz-option >}}
{{< quiz-option >}}When you want session replay of the product-page Ask AI widget.{{< /quiz-option >}}
{{< quiz-feedback >}}
APM answers “which service, how slow, how many errors?” Agent Observability answers “what did the assistant do in this chat?”
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

| Question | Use |
| --- | --- |
| Is chatbot / agent / mcp down or slow? | **APM** (service map, `/prompt` errors, latency) |
| What did the user ask, which tool ran, what did the model return? | **Agent Observability** |
| Did checkout fail on purpose? | **APM** on **payment** (`paymentFailure`) |
| Did shoppers use product-page Ask AI? | **DXA** / RUM (later module) |

## What you learned

* The shop assistant is chatbot → agent → tools, not the payment flag.
* Agent Observability is the conversation view: prompt, LLM, tools, tokens, answer.
* APM remains the service view. You will use both.

Quality scores, runtime guardrails, and custom evaluators are a longer **Agent Observability** workshop. You now know where to look for a real Astronomy Shop chat.

{{< pager prev="/en/splunk4rookies/observability-cloud-2027/modules/" prevLabel="Back to Lessons" >}}
