---
title: ITSI Create Custom NEAP
linkTitle: 5.1 ITSI Create Custom NEAP
weight: 1
time: 10 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

Because you configured the inbound notification rules for Catalyst Center and SolarWinds in the previous step, you should soon see episodes being generated for those sources. You may notice ITSI is applying the default aggregation policy, which creates initial episodes before you define your own grouping. However, for this dataset we want episodes grouped by location. This enables correlation between Catalyst Center and SolarWinds alerts, a differentiating feature of ITSI event management.

{{% exercise title="Create a Custom NEAP" %}}

**1.** Navigate to **Alerts and Episodes**. Review any recently created episodes. Notice that they are using the **Default Policy** to group the alerts. As the break scenario in this environment is on a 30 minute cycle (15 minutes healthy, 15 minutes unhealthy), it may take up to 15 minutes before you see episodes.

{{% notice style="Info" %}}
The Alerts and Episodes view shows all current notable events and the episodes they have been grouped into

![Alerts and Episodes](../../images/alerts-and-episodes.webp?width=40vw)
{{% / notice %}}

**2.** Navigate to **Configuration** > **Event Management** > **Notable Event Aggregation Policies**.

**3.** Click **Create Notable Event Aggregation Policy** at the top of the page.

{{% notice style="Info" %}}
ITSI includes several built-in policies. You will create a new one specifically for grouping network site alerts from multiple vendors

![Create NEAP](../../images/create-neap.webp?width=40vw)
{{% / notice %}}

**4.** Under **Filtering Criteria and Instructions**, click **Add Rule (OR)** and add `orig_sourcetype` matches `cisco:dnac:issue`.

**5.** Click **Add Rule (OR)** and enter `orig_sourcetype` matches `solarwinds:alert:hec`.

**6.** Under **Group alerts into episodes based on**, select **Static Correlation**. Remove `host` and add `subcomponent`. Both integrations populate this field with a site name, allowing alerts from different vendors at the same site to join one episode. Leave **Enable advanced editing** off.

**7.** Under **Break episode**, replace the default condition with **the flow of events into the episode paused for**. Set the duration using the separate controls:

| Days | Hours | Minutes | Seconds |
| --- | --- | --- | --- |
| `0` | `0` | `10` | `0` |

The **Seconds** control accepts only `0` through `59`. Enter `10` in **Minutes**, rather than `600` in **Seconds**. Confirm that the collapsed condition describes a pause of **10 minutes**.

{{% notice style="info" %}}
After ten minutes without new events, the episode stops accepting events. The next matching event starts a new episode. This controls the collection window; the action rule you configure below handles the episode's severity and status when alerts recover.
{{% /notice %}}

{{% notice style="Info" %}}
Filtering criteria define which alert sources this policy applies to, and the grouping field determines how episodes are formed

![Filtering Criteria](../../images/filtering-criteria.webp?width=40vw)
{{% / notice %}}

{{% notice style="info" %}}
This exercise uses **Static Correlation** because you already know the shared location field. **Dynamic Correlation (EventiQ Detect)** is a separate option for analyzing alert data to recommend grouping fields. **EventiQ Detect** in **IT Service Intelligence (ITSI)** uses machine learning algorithms to compare field values and correlate notable events into episodes. Instead of defining manual attributes to correlate events, you can automatically identify the correct attributes to use in your grouping policies. After you onboard alerts to ITSI, you can set criteria to filter alerts, and use Event iQ to create your event correlation policies based on an analysis of historical event data.

Using **EventiQ Detect** in your workflow helps you quickly set up automated alert monitoring, reduce alert noise, and execute event actions. Additionally, algorithms can be continuously tuned to fit your environment's alerting needs.
{{% /notice %}}

**8.** Expand **Episode information**.

* Set **Episode Title** to **Static value** and enter `Network Issue Impacting: %subcomponent%`
* Set **Episode Severity** to **Same as the highest severity**
* Click **Next** at the top of the page

{{% notice style="Info" %}}
Using %subcomponent% in the episode title automatically populates the affected site name in every episode created by this policy

![Episode Information](../../images/episode-information.webp?width=40vw)
{{% / notice %}}

**9.** Configure the **Action Rules**.

{{% notice style="info" %}}
Set up action rules within an aggregation policy to take automated actions when an episode's activation criteria are met. Action rules are optional and you can define more than one per aggregation policy.
{{% /notice %}}

* Click **Add rule**. Select **If all event type severities are**, choose **Normal**, and enter `60` in **In seconds**.
* Add **Change severity to** > **Normal** for **the episode**.
* Add **Change status to** > **Resolved** for **the episode**.
* Click **Next**.

Keep this value at **60 seconds**. This action-rule control accepts a total number of seconds and is separate from the days/hours/minutes/seconds controls used for the episode break.

{{% notice style="Info" %}}
Action rules enable automatic episode resolution when all contributing alerts return to normal, reducing manual triage

![Action Rules](../../images/action-rules.webp?width=40vw)
{{% / notice %}}

**10.** Enter `Network Events by Location` for the **Policy Title**. Click **Enabled** for the Status. Click **Next**.

{{% notice style="Info" %}}
Enable the policy immediately so it begins grouping incoming alerts as soon as it is saved

![Policy Title](../../images/policy-title.webp?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="Nice Job!" %}}
Your custom NEAP is now active. Catalyst Center and SolarWinds alerts that share the same site will be grouped into a single episode titled with the affected location.

Continue to the next section to validate the full end-to-end configuration.
{{% / notice %}}

{{% /exercise %}}
