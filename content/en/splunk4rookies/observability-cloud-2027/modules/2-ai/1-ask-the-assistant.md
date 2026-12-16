---
title: 1. Verify the shop assistant
weight: 1
---

Your workshop already has a load generator talking to the **chatbot** with other sample questions (products, currencies, promotions). That background traffic is fine, but it is not this ticket.

You will **not** see a red error in the chat. First check a **9-year-old** recommendation (that one should look right), then ask the **11-year-old** question so you can find that chat in Agent Observability next.

{{% exercise title="Verify a 9-year-old, then the 11-year-old" %}}

* Open the Astronomy Shop URL your instructor gave you.
* Open the assistant either way:
  * Click **Chat** in the shop header, or
  * Add **`/chatbot/`** to the shop URL. Example: `https://workshop.splunko11y.com/chatbot/`.
* You should see **Astronomy Shop agent**, a chat box, and **sample question** buttons.

![Astronomy Shop agent chatbot before you send a question](../images/chatbot-empty.webp)

Use the buttons. This class plays a **recording** of a real model session, so the assistant cannot rephrase or guess a new question. The buttons send the exact wording the recording (and the tools) already know.

**1. Nine-year-old**

* Click **Recommend a telescope for a 9-year-old.**
* You should get the **National Park Foundation Explorascope** at **$101.96**, with a product photo.

![Astronomy Shop agent recommending the Explorascope for a 9-year-old](../images/chatbot-reply-9.webp)

**2. Eleven-year-old**

* Click **Recommend a telescope for an 11-year-old.**
* This is the support ticket: **Optical Tube Assembly** at **$3,599**. That does not look age-appropriate for a kid.

![Astronomy Shop agent recommending the Optical Tube Assembly for an 11-year-old](../images/chatbot-reply.webp)

{{< quiz question="Does the 11-year-old recommendation make sense?" >}}
{{< quiz-option correct=true >}}No. A $3,599 Optical Tube is not a kids' scope.{{< /quiz-option >}}
{{< quiz-option >}}Yes. Two years older should mean a much more expensive telescope.{{< /quiz-option >}}
{{< quiz-option >}}You cannot tell until the chat shows an error.{{< /quiz-option >}}
{{< quiz-feedback >}}
**No. A $3,599 Optical Tube is not a kids' scope.**
The Explorascope is a starter scope a kid can use. The Optical Tube is a professional part — not age-appropriate, unless they are in an Early Entrance Program at Oxford or M.I.T. The chat can still look successful. Next you will open that 11-year-old conversation in Agent Observability.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

{{% notice title="This is a recorded session" style="info" %}}
We already asked a real language model these questions once, and **saved those sessions**. The shop assistant is playing the recordings back.

You still see the **full flow**: your question, the live shop tool, and the model's answer. Agent Observability will show the same path. The class does not call a paid model, so nobody spends tokens, and everyone gets the same recommendations.

That is why the **sample buttons** matter. A live model could understand “what should I buy for my kid who is eleven?” — this recording cannot. A different sentence has no recording, so the assistant cannot answer it in this workshop.
{{% /notice %}}

**If you have time:** click **Recommend a telescope for a 15-year-old.** You should get the **Starsense Explorer Refractor Telescope** at **$349.95**, with a product photo — closer to the 9-year-old than to the $3,599 tube.

![Astronomy Shop agent recommending the Starsense Explorer for a 15-year-old](../images/chatbot-reply-15.webp)
