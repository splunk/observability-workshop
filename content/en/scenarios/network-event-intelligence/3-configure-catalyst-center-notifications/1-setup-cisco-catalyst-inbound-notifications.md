---
title: Setup Cisco Catalyst Inbound Notifications
linkTitle: 3.1 Setup Cisco Catalyst Inbound Notifications
weight: 1
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

**ITSI** includes a data integration for **Cisco Catalyst Center** with preconfigured alert mappings. In this workshop you will add a custom connection and leave the built-in default connection inactive. This lets you customize the search, mappings, and throttling for the workshop data.

In this section you'll customize the alert so that you can correlate alerts from different tools at the same location as well as update the status mapping so that episodes can automatically resolve when the service health returns to normal.

{{% exercise title="Configure Alert Integrations" %}}

**1.** In ITSI, navigate to **Configuration** > **Data Integrations**.

**2.** Under the **Alerts** section of the **Integrations library**, select **Cisco Catalyst Center**.

{{% notice style="Info" %}}
The Alerts section of the Data Integrations library contains the pre-built connections for Catalyst Center and Meraki

![Data Integrations](../../images/data-integrations-alerts.webp?width=40vw)
{{% / notice %}}

**3.** Click **Add connection**.

{{% notice style="Info" %}}
Adding a custom connection lets you control the search, field mappings, and throttling behavior independently from the default

![Add Connection](../../images/add-connection.webp?width=40vw)
{{% / notice %}}

**4.** Enter `Catalyst Center Alerts` for the name. Use the following search:

```splunk
index=netops sourcetype="cisco:dnac:issue"
| eval itsi_site = case( isnotnull(SiteNameHierarchy) AND SiteNameHierarchy!="", mvindex(split(SiteNameHierarchy, "/"), 3), isnotnull(DeviceName) AND DeviceName!="", "Store-" . mvindex(split(DeviceName, "-"), 0) )
```

**5.** Click **Validate** to load the fields returned by the search. Use the standard validation option; this exercise does not require AI validation.

**6.** Open **Search time range** and select **Relative**. Set **Earliest** to `5` **Minutes Ago**, keep **No snap-to** and **Latest: Now**, then click **Apply**. The control should show **Last 5 minutes**.

{{% notice style="Info" %}}
Validation makes the source fields available for mapping. Use **Preview results** after editing the mappings to check the transformed values.

![Validate Connection](../../images/validate-connection.webp?width=40vw)
{{% / notice %}}

{{% notice style="info" %}}
When a step specifies **Field: name**, select that field from the dropdown. Do not type `Field: name` and add it as a new literal value. Literal values, such as `resolved` and `P1`, are text to compare against. An existing token can be removed with its **×** button.
{{% /notice %}}

**7.** For **Source**, select **Mapping rule** and then **Coalesce**.

**8.** Select **Field: DeviceName** as the first field and **Field: SiteName** as the second. Use **Add row** to add the second field if needed.

**9.** For **else use this default value**, select **Field: IssueSpecificEntityValue**. Coalesce uses the first available value, so alerts without a device name can still identify their source.

{{% notice style="Info" %}}
The Source field is used to identify the origin of the alert within ITSI episodes

![Update Source](../../images/cat-center-notification-config-1.webp?width=40vw)
{{% / notice %}}

**10.** For **Severity ID**, select **Mapping rule** and **Value case mapping**.

**11.** Make the first condition **Field: IssueStatus** **is equal to (not case sensitive)** `resolved`, then select **Normal** for **then use**. Edit the existing rows and use **+** to add a row as needed.

**12.** Configure the remaining conditions in this order:

| Order | Field | Comparison value | Then use |
| --- | --- | --- | --- |
| 1 | **Field: IssueStatus** | `resolved` | **Normal** |
| 2 | **Field: vendor_severity** | `P1` | **Critical** |
| 3 | **Field: vendor_severity** | `P2` | **High** |
| 4 | **Field: vendor_severity** | `P3` | **Medium** |
| 5 | **Field: vendor_severity** | `P4` | **Low** |
| Default | No match | | **Info** |

Choose each severity from the existing options, rather than adding it as a **New value**. Use **is equal to (not case sensitive)** for each condition. Keep the `resolved` condition first so a recovery alert becomes **Normal**, even when it still carries its original priority.

{{% notice style="Info" %}}
Map Catalyst Center severity values to the ITSI severity scale so episodes display the correct priority

![Severity ID Mapping](../../images/severity-mapping.webp?width=40vw)
{{% / notice %}}

**13.** For **Title**, keep **Composition**, remove all existing tokens, and select only **Field: IssueSpecificSummary**.

**14.** For **Subcomponent**, keep **Mapping rule** > **Coalesce**. Replace **Field: subcomponent** with **Field: itsi_site** and leave the default `-` unchanged. The search calculates `itsi_site` so these alerts use the same location names as the SolarWinds alerts.

Leave the other template mappings unchanged.

{{% notice style="Info" %}}
The `subcomponent` value is the shared location key you will use to group alerts from both vendors. Service association adds the service context.

![Catalyst Center title and site mappings](../../images/subcomponent-config.webp?width=40vw)
{{% /notice %}}

**15.** Before enabling throttling, select **Last 24 hours** under **Preview alerts from**, click **Preview results**, and expand an alert. Check the transformed values:

| Field | Expected value |
| --- | --- |
| `title` | The issue summary from `IssueSpecificSummary` |
| `src` | A device, site, or the fallback entity value |
| `subcomponent` | The site name, such as `Store-SJC12` |
| Severity | **Normal** when `IssueStatus` is `resolved`; otherwise the mapped priority |

**16.** Under **Schedule**, set **Run Every** to **minute**.

**17.** Under **Association**, add the `NY HQ`, `Store-SJC10`, and `Store-SJC12` services. Imported service names may include an ID in parentheses; select the matching site name.

**18.** Enter `SiteNameHierarchy` in **Entity Lookup Field**.

**19.** Turn on **Enable throttling**, set **Suppress period** to `1` minute, and leave **Throttle incoming events with same severity** unchecked.

Keep the suppression period at one minute for this workshop. A longer period can suppress the scenario's recovery alerts and leave an episode unresolved. Keep the event fingerprint unchanged so the aggregation policy can recognize recovery of the same alert type.

{{% notice style="info" %}}
Throttling adds `earliest=-1m latest=now` to the search and makes **Search time range** read-only. A preview may be empty during the scenario's healthy period because the search now looks back only one minute. Selecting a wider preview time range does not override these search modifiers.
{{% /notice %}}

![Catalyst Center schedule, service association, and throttling](../../images/catalyst-schedule-throttling.webp?width=40vw)

**20.** Click **Save and activate**. Confirm that `Catalyst Center Alerts` is **Active** in the connections list.

{{% notice style="Primary" title="Nice Job!" %}}
Catalyst Center alerts are now flowing into ITSI as normalized notable events linked to their site service.

In the next section you'll add SolarWinds as a second alert source so ITSI can correlate events from both vendors.
{{% / notice %}}

{{% /exercise %}}
