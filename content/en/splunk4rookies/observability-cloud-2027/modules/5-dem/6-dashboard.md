---
title: One view, multiple perspectives
linkTitle: 6. One view, multiple perspectives
weight: 6
time: 5 minutes
---

Synthetics provides the **lab** perspective of user experience, while RUM provides the **field** perspective. While the lab is controlled and operating regardless of user traffic, the field reflects the reality of our end users - including all uncontrolled variables like activity, device version, network, geolocation, and so on.

{{% exercise title="Read the combined dashboard" %}}

From the main menu, select **Dashboards** and open the `Splunk4Rookies - DEM` dashboard in the Digital Experience — Astronomy Shop dashboard group. Spend a few minutes to understand:

What are the charts telling us?
Why is segmenting by location useful?

<!--  
![Combined RUM and Synthetics dashboard](../images/dem-dashboard.png)
-->
{{% /exercise %}}

## Better together

What does comparing Synthetic metrics to RUM help us understand? Here are some examples.

| Pair these | Synthetic says | RUM says | Together they tell us |
| --- | --- | --- | --- |
| Synthetic LCP vs. real user LCP | What the page does under controlled conditions | What customers on real devices and networks got | Whether a slowdown is our application or our customers' conditions. If the lab is fast and reality is slow, the problem could be related to the users' network, devices, or a scenario outside of our testing. |
| `Checkout` synthetic transaction duration vs. Real User checkout workflow duration | How long a scripted workflow takes | How long real workflows take | Real users take longer to complete workflows for many reasons. If the synthetic transaction is still fast, we are providing the best possible starting point for users. If the synthetic transaction slows down, we need to address something on our side. |
| Synthetic uptime vs. RUM Page Views | If the workflow is healthy | If users are attempting any workflows | Lack of RUM traffic doesn't mean we can't catch issues with critical user journeys. |

{{< quiz question="Why is it important to understand these different points of view?" >}}
{{< quiz-option >}}There's not a problem if only our Synthetics test is failing but our RUM data looks fine.{{< /quiz-option >}}
{{< quiz-option >}}If Synthetics is all green but RUM is showing issues, it's always the end users' fault - or the network.{{< /quiz-option >}}
{{< quiz-option correct=true >}}Synthetics helps us understand if a root cause of an issue is within our control, while RUM helps us prioritize issues based on end user impact.{{< /quiz-option >}}
{{< quiz-feedback >}}
Issues surfaced by both Synthetics and RUM can have many causes. It's important to understand the baseline of performance and experience in both the lab and the field, and understand what comparison between them means for our application health. Synthetics gives us control, and RUM captures the chaos.
{{< /quiz-feedback >}}
{{< /quiz >}}

Learn more in [Splunk RUM custom dashboards](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/real-user-monitoring/splunk-rum-dashboards/splunk-rum-custom-dashboards) and [Browser test metrics](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/synthetic-monitoring/browser-tests-for-webpages/browser-test-metrics).
