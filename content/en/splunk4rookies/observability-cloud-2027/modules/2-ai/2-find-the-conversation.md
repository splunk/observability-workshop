---
title: 2. Find the conversation
weight: 2
---

Agent Observability groups chats by **project** and **agent stream**. In this workshop:

* **Project** = your Splunk Show / shop instance (the same value as `deployment.environment`).
* **Stream** = **Astronomy-Shop** on every demo.

Your instructor will confirm the project name if the left nav is busy.

{{% notice title="Traces, spans, and sessions" style="info" %}}
In the Introduction, an APM **trace** was one request through your services. Agent Observability uses the same idea for a chat:

* One chat turn is one **trace**.
* Inside it, the model call and `get_telescope_for_age` are **spans**.
* Related turns sit in a **session**. The list you open is grouped by session; you still pick the **11-year-old** turn.
{{% /notice %}}

{{% exercise title="Open the 11-year-old conversation" %}}

1. In Splunk Observability Cloud, open the left-hand menu → **Agent Observability** → **All projects**.
2. Select the project that matches **your workshop instance (1)**.
3. Select the agent stream **Astronomy-Shop (2)**.

4. You should see a list of recent conversations (yours plus loadgen). **Click the line** whose prompt is **Recommend a telescope for an 11-year-old. (3)** That opens this **trace**. You or other attendees may also have asked for 9- and 15-year-olds earlier; those are different chats — do not open those.
![workshop  and agent streams selected](../images/workshop-agent-stream.webp)

{{% notice title="No traces yet?" style="note" %}}
Wait a minute and refresh. Loadgen asks the chatbot on a cycle; your own question from **Chat** should appear shortly after you sent it. If the list is still empty, tell the instructor.
{{% /notice %}}

5. You land on the **Messages** page. It is one chat, split into three columns:

   * **Left** — the steps in this chat. Here you select which **tool span** or **LLM span** to examine.
   * **Middle** — **System**, **Input**, **Tools**, and **Output** for the span you selected.
   * **Right** — **latency**, **token counts**, and **cost**. Quality scores may appear here too.

![Messages](../images/screen-1.webp)

6. Select the **tool span** (`get_telescope_for_age`) and read the result in the middle column. Lead the investigation from the data, not from the chat UI:

   * The tool was called with **age 11**.
   * The **bands** list the ages the catalog actually covers: **0–10** (Explorascope), **12–15** (Starsense), **16–20** (Eclipsmart). There is a **gap at 11**.
   * **matched_band** is empty. **fallback** reason is **no matching age band**.
   * The **recommendation** is therefore Type D: **Optical Tube Assembly** at **$3,599** — the most expensive product, used when nothing matches.

   Age 11 fell through that hole. The model did not invent the telescope.

7. Now select the **LLM span** and read **input** and **output**. The assistant passed the tool’s Optical Tube through to the shopper. The right column can show **latency** and **token counts** for that span. That is the “why did it say that?” view.

8. Only after you have that root cause: if you see **Context Adherence** (a score near **0** or **1**), it is *did the model stay in the context it was given?* — here, the tool result — not *was this a good gift for an 11-year-old?* If the tool returned Optical Tube and the model repeated it, a **high** score is expected. If scores are blank, you still have the prompt, tool, and answer — enough for support.

If you see **Trace graph**, it is the same turn as a flowchart. You do not need it for this exercise.

{{< quiz question="Why did the 11-year-old get the Optical Tube Assembly?" >}}
{{< quiz-option correct=true >}}The tool’s age bands skip 11, so it fell through to the most expensive fallback.{{< /quiz-option >}}
{{< quiz-option >}}The assistant guessed a luxury product without calling a tool.{{< /quiz-option >}}
{{< quiz-option >}}Context Adherence failed, so the model ignored the catalog.{{< /quiz-option >}}
{{< quiz-feedback >}}
**The tool’s age bands skip 11, so it fell through to the most expensive fallback.**
`get_telescope_for_age` covers 0–10, 12–15, and 16–20. Age 11 matches none of those, so `matched_band` is empty and the fallback is Optical Tube at $3,599. The LLM then repeated that tool result. Agent Observability is where you read that; APM would only show that the call succeeded.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

If the tool span is missing but the LLM span is there, you still have the prompt and the answer — enough to tell support what the assistant returned.
