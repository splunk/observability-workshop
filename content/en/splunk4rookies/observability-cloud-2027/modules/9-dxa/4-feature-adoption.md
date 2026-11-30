---
title: 4. Feature Adoption
weight: 4
---

Remember the **Ask AI** feature on Astronomy Shop product detail pages? Product leadership wants to know whether customers are using it — including the quick prompts below the text input field.

![Ask AI feature with quick prompt buttons on an Astronomy Shop product detail page](../images/ask-ai-astronomy.webp)

**Time series analyses** visualize trends over time and let us drill into specific periods with session replay. Adoption trends help product teams decide whether to invest in, redesign, or retire a feature. See [Create a time series analysis](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/digital-experience-analytics/analyses-in-digital-experience-analytics/create-a-time-series-analysis) for more.

{{% exercise title="Understand feature adoption" %}}

1. Navigate to the **Analyses** tab of the Astronomy Shop DXA project.
2. Open the time series analysis **`AI feature adoption`**.

    ![Time series chart showing AI feature adoption and quick prompt usage over time](../images/ai-feature-adoption-timeseries.webp)

    Look at the chart to see whether all of the AI quick prompts are used equally or if one is less popular. Prompt popularity depends on how you and your workshop classmates interacted with the shop during the shopping exercise.

    {{< quiz question="Why is a feature adoption time series chart useful for a product team?" >}}
    {{< quiz-option >}}It identifies which backend microservice is throwing HTTP errors during Ask AI requests.{{< /quiz-option >}}
    {{< quiz-option correct=true >}}It shows whether adoption is growing, plateauing, or declining over time, informing product investment decisions.{{< /quiz-option >}}
    {{< quiz-option >}}It automatically replaces unpopular quick prompts with new ones.{{< /quiz-option >}}
    {{< quiz-feedback >}}
    A time series showing when users interact with a feature helps teams understand whether adoption is growing, plateauing, or declining. That informs product investment decisions — whether to improve the feature, change its placement, or revisit the strategy entirely.
    {{< /quiz-feedback >}}
    {{< /quiz >}}

3. Click a data point on the chart to load relevant **session replays**.
4. Open a session replay and watch the playback. Session details appear at the top, interactions appear in the timeline on the left and on the playback bar, and the pane on the right recreates what the end user saw and experienced.

    ![Session replay of a user interacting with the Ask AI feature on a product page](../images/ai-feature-adoption-replay.webp)

    {{< quiz question="What value does session replay add when analyzing feature adoption?" >}}
    {{< quiz-option >}}It replaces time series metrics so you no longer need adoption charts.{{< /quiz-option >}}
    {{< quiz-option >}}It captures backend database queries triggered by the Ask AI feature.{{< /quiz-option >}}
    {{< quiz-option correct=true >}}It reveals why adoption may be lower than expected by showing what the user actually saw and did.{{< /quiz-option >}}
    {{< quiz-feedback >}}
    Metrics tell us adoption is low; replay shows us *why* — for example, users scrolling past the feature, a popup obscuring it, or confusion about how to use the quick prompts.
    {{< /quiz-feedback >}}
    {{< /quiz >}}

{{% /exercise %}}

Feature adoption tells us what users choose to engage with. Next, let's look at signals that reveal when the experience is going wrong.
