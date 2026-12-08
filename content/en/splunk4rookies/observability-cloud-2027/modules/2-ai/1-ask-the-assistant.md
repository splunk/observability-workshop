---
title: 1. Ask the shop assistant
weight: 1
---

You need a conversation you can find in Agent Observability. Loadgen already chats in the background, but asking once yourself makes the story yours.

{{% notice title="Use /chatbot/ — not product-page Ask AI" style="warning" %}}
Product detail pages have **Ask AI** chips (summarize reviews). That is a different feature, used in the Digital Experience Analytics module. For Agent Observability, open the shop **chatbot**.
{{% /notice %}}

{{% exercise title="Ask for the catalog" %}}

* Open the Astronomy Shop URL your instructor gave you, and append **`/chatbot/`**. Example: `https://workshop.splunko11y.com/chatbot/`.
* You should see **Astronomy Shop agent**, a chat box, and sample questions including **Show all available products in the store.**

![Astronomy Shop agent chatbot before you send a question](images/chatbot-empty.webp)

* Click that sample question, or type it exactly:

  ```text
  Show all available products in the store.
  ```

* Wait until the assistant replies with a product table (names, prices, categories). That prompt is recorded in the demo cassette, so the answer is stable for the class.

![Astronomy Shop agent answering with the product catalog](images/chatbot-reply.webp)

{{< quiz question="If Place Order showed an error modal on the shop earlier, is that the assistant failing?" >}}
{{< quiz-option correct=true >}}No. That modal is the checkout paymentFailure flag (~50% of charges). The chatbot is a different path.{{< /quiz-option >}}
{{< quiz-option >}}Yes. The assistant is what places the order, so the modal is an agent bug.{{< /quiz-option >}}
{{< quiz-option >}}Yes. You must turn aiRunawayAgent on to see a good chat.{{< /quiz-option >}}
{{< quiz-feedback >}}
Checkout errors are injected on **payment**. The assistant is chatbot → agent → MCP tools. Leave **aiRunawayAgent** off. You asked a catalog question so the next page has a predictable conversation to open.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="Why the answer looks scripted" style="info" %}}
This demo **replays recorded LLM responses** (VCR) so the workshop does not send traffic to a paid model. Tool calls still hit the real Astronomy Shop (catalog, ads, cart). That is enough for Agent Observability: you will see the prompt, the tools, and the returned answer.
{{% /notice %}}
