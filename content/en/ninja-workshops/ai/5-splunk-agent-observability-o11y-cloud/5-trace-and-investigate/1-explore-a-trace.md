---
title: Explore a Trace
linkTitle: 1. Explore a Trace
weight: 1
time: 5 minutes
---

Open Splunk Agent Observability and work through a real trace from the traffic you just generated.

{{< exercise title="Investigate agent behavior" >}}

{{< step title="Find your Project Name and Instance ID" >}}

Execute the following commands using the terminal connected to your EC2 instance:

```bash
echo $SPLUNK_AO_PROJECT
echo $INSTANCE
```

Make a note of the result, which will be something like `splunk-sao-workshop` and `shw-51ea`. This will be
the name of your Project and Agent Stream below.

{{< /step >}}

{{< step title="Open your project and agent stream" >}}

**1.** In your browser, navigate to Splunk Observability Cloud at `https://app.us1.signalfx.com/`. Ensure the **`Observability Workshop AMER`** org is selected.

**2.** Using the left-hand menu, navigate to `Agent Observability` -> `All projects`.

**3.** Select the project that matches the project name you found above (such as `splunk-sao-workshop`).

**4.** Select the agent stream that matches the Instance ID you found above (such as `shw-9787`). 

![Project and agent stream selection](../../images/sao-project.webp?width=750px)

{{< /step >}}

{{< step title="Scan the trace list" >}}

Review the list of recent traces, one per message you sent. Note the high-level signals
available at a glance, such as number of input tokens, output tokens, and spans.


![Trace list](../../images/galileo-traces.webp?width=750px)

{{< /step >}}

{{< step title="Open a trace and read the span tree" >}}


Open the trace for the Lisinopril dosage question. You should see a single trace containing a
nested **LLM span** for the chatbot node and a **tool span** for `search_medicine_qa`
(retrieval). Expand the tree to follow the agent's path end to end.

![Trace detail with nested spans](../../images/galileo-trace-view.webp?width=750px)

{{< /step >}}

{{< step title="Inspect a span" >}}

Select the **Healthcare Assistant `gpt-6-luna`** span and confirm it captured the **system and user messages**, 
the **Output**, **Token Counts**, **Latency**, and **Agent Cost**. This
is the detail that lets you explain *why* the agent answered the way it did.

![Span detail](../../images/galileo-llm-span.webp?width=750px)

{{< /step >}}

{{< step title="View the Trace Graph" >}}

Next, click on the **`Trace graph`** tab, which provides a visual, step-by-step view of how 
this specific interaction executed across the system. 

![Trace Graph](../../images/galileo-trace-graph.webp?width=750px)

{{< /step >}}

{{< /exercise >}}