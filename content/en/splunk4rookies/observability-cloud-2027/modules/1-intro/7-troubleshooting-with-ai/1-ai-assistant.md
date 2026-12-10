---
title: 1. AI Assistant
weight: 1
---

The **AI Assistant in Observability Cloud** is a natural-language interface for investigating your environment. Instead of choosing which view to open, which filters to apply, or how to write a SignalFlow query, you describe what you want to know. The Assistant decides which data to query across **APM**, **RUM**, **Infrastructure**, **Logs**, **Synthetics**, and **Alerts**, then summarizes what it found with links back to the evidence.

You can use it to:

* Diagnose issues when you don't yet know the root cause or the affected component.
* Investigate errors, latency, and resource anomalies across services and environments.
* Retrieve relevant traces, logs, alerts, and metrics without building queries.
* Generate SignalFlow from a plain-English description.
* Get up to speed on an unfamiliar service and what it depends on.

## How the Assistant investigates

When you send a prompt, the Assistant breaks it into steps and shows each one as it runs. For example, to answer *"What's wrong with the payment service?"* it might:

1. Identify the service and environment you're asking about. With **Use page context** turned on, it uses the filters from the page you are viewing.
2. Query APM for the service's request rate, error rate, and latency, and compare them to normal behavior.
3. Look at upstream and downstream dependencies to see where errors originate.
4. Fetch example error traces and the span tags that are common to them, such as `version`.
5. Search the related logs for error messages from the same service and time range.
6. Summarize the likely cause, the supporting evidence, and suggested next steps.

These are the same steps you took manually through **RUM**, **APM**, **Tag Spotlight**, and **Logs**. The Assistant runs them for you.

{{% exercise title="Ask the AI Assistant about the payment failure" %}}

* In Splunk Observability Cloud, go to **APM** and open the **payment** service in your workshop environment.
* Select the **AI Assistant** icon (✨) in the toolbar on the right side of the screen.
* Select **New chat** in the upper-right corner of the Assistant to start with a clean context.
* Make sure **Use page context** is turned on.
* Enter the following prompt and send it:

  ```text
  We're getting reports of a potential customer satisfaction issue with the Astronomy Shop application. Can you do the first triage and see what's going on?
  ```

  * Alternatively, start with a broader question and let the Assistant decide where to look. The more specific you can be, the better the outcome.
* Watch the steps that appear while the Assistant works. Notice which data sources it queries.
* When the answer appears, you can ask follow-up questions in the same chat. The Assistant remembers the context of the conversation:

{{% /exercise %}}

## Reading the Assistant's answer

The screenshot below shows the Assistant's response to the broader triage prompt. In under three minutes, it did what took you most of this workshop to do by hand, and it found more. It also offered additional follow-up questions, or you can ask your own.

![AI Assistant triage of the Astronomy Shop checkout errors](../images/ai-assistant.webp)

Notice how the answer is structured:

* **Activity summary:** *Worked for 2m 46s* and *22 activities*. Select it to expand every step the Assistant took, such as the queries it ran and the data it retrieved.
* **Summary:** a one-line statement of the problem, here slow cart navigation and frequent checkout failures.
* **What's happening:** the evidence, with real numbers. About half of `/api/checkout` requests fail, and the cart page is slow. A sampled trace shows the `payment` service failing and retrying. Links such as **Inspect the trace** take you straight to the evidence.
* **Impact:** how many user sessions were affected, with automated and bot traffic excluded.
* **Confidence and limitations:** how sure the Assistant is, and what it could *not* confirm. Read this section carefully before you act.
* **Next actions:** prioritized recommendations for who should do what.
* **Suggested follow-up prompts:** one-click questions to continue the investigation.

The Assistant also surfaced things you did not look at. It traced the payment failures back to the `paymentFailure` feature flag that your instructor set to 50% before the workshop, and it found a separate frontend `CartPageError` on the cart page. This is the real value of AI-assisted troubleshooting: it checks more data, faster, than a person can. You still decide what to do with the results.

{{< quiz question="How does the Assistant's conclusion compare with what you found manually?" >}}
{{< quiz-option correct=true >}}It should agree that the payment service is failing checkouts, and it may add context you didn't see, such as the feature flag behind the failures or other issues.{{< /quiz-option >}}
{{< quiz-option >}}It always finds a completely different root cause because it uses different data.{{< /quiz-option >}}
{{< quiz-option >}}It can only answer questions about metrics, not traces or logs.{{< /quiz-option >}}
{{< quiz-feedback >}}
The Assistant works with the same telemetry you explored by hand, so a good answer should be consistent with your own findings. Because it can check more data in less time, it may go further than you did. Always confirm AI conclusions by opening the evidence it links to.
{{< /quiz-feedback >}}
{{< /quiz >}}

## Prompting tips

* **Be specific.** Name the service, the environment, and a time range. *"Investigate the latency increase in checkout in the production environment over the past hour"* works better than *"Why is it slow?"*
* **Use page context.** Start from the page that shows the problem, with **Use page context** turned on. The Assistant uses the page's filters as context.
* **Iterate.** Ask follow-up questions to narrow the investigation, just as you would with a colleague.
* **Start a new chat** when you change topic. Each conversation has a limited context.
* **Verify.** Treat answers as a strong starting point, and confirm the conclusion with the linked evidence before you act on it.

{{% notice title="Other places you'll find the AI Assistant" style="info" %}}
The same Assistant is built into other parts of the product. For example, it can analyze a single trace from the trace waterfall, summarize the logs in a Logs search, explain and tune queries in **Database Monitoring**, and assess vulnerability risk in **Secure Application**.
{{% /notice %}}
