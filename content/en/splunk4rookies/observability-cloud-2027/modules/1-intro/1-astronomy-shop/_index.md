---
title: The Astronomy Shop
linkTitle: 1. The Astronomy Shop
weight: 1
time: 5 minutes
description: Explore the OpenTelemetry Demo application and generate telemetry data for the workshop modules.
aliases:
  - /splunk4rookies/o11y-rookies-26/modules/1-intro/1-astronomy-shop/
---

{{< persona role="Curious astronomer" >}}
{{< persona-situation >}}You are browsing the Astronomy Shop for telescopes, star charts, and accessories.{{< /persona-situation >}}
{{< persona-goal >}}Complete several checkouts so the later modules have telemetry to investigate.{{< /persona-goal >}}
{{< /persona >}}

> [!IMPORTANT]
> The **Astronomy Shop** is the Splunk version of the OpenTelemetry Demo — a microservices e-commerce application fully instrumented with OpenTelemetry. It generates metrics, traces, and logs across multiple services written in different languages. The telemetry data you generate here will be used in whichever modules your trainer selects.

{{% exercise title="Explore the Astronomy Shop" %}}
Your instructor will provide the URL for the Astronomy Shop.
Explore and interact with the shop as a real customer would:

* Browse the catalog and open several products to view their details and descriptions.
* Add a variety of items to your cart.
* Proceed to checkout and complete a purchase.
* Repeat this process **three to five times**, purchasing different items each time. These interactions will generate the telemetry data used throughout the workshop.
* Optional, if your session includes Agent Observability: open **`/chatbot/`** on the same shop URL and ask `Recommend a telescope for an 11-year-old.` That is the shop assistant, not the product-page **Ask AI** chips.
* If possible, also access the shop using a mobile phone or tablet. Using different devices helps generate more varied and interesting telemetry data.

![ui](images/1-shop.webp)

{{< quiz question="Did everything work smoothly, or did you notice anything unusual during checkout?" >}}
{{< quiz-option correct=true >}}Slow responses or errors during checkout are intentional.{{< /quiz-option >}}
{{< quiz-option >}}Checkout completed instantly, with no errors.{{< /quiz-option >}}
{{< quiz-option >}}The shop failed to load, so no telemetry was produced.{{< /quiz-option >}}
{{< quiz-feedback >}}
Some services in the Astronomy Shop have deliberately injected issues. You may have noticed slow responses or errors during checkout — this is intentional and will be investigated in the workshop modules.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}
