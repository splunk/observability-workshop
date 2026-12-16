---
title: Configure SolarWinds Inbound Notifications
linkTitle: 4.1 Configure SolarWinds Inbound Notifications
weight: 1
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

In this section you will configure the **SolarWinds** alert data integration in **ITSI**. Its template provides the starting field mappings. You will adapt them to the workshop alerts so both vendors use consistent severity and location fields. No separate content pack installation is needed in this step.

{{% exercise title="Configure SolarWinds Inbound Notifications" %}}

**1.** In ITSI, navigate to **Configuration** > **Data Integrations**.

**2.** Under the **Alerts** section of the **Integrations library**, select **Solarwinds**.

{{% notice style="Info" %}}
The **SolarWinds** data integration provides preconfigured mappings that you can customize for your alerts.

![SolarWinds alert data integration](../../images/data-integrations-alerts.webp?width=40vw)
{{% / notice %}}

**3.** Enter `Solarwinds Alerts` for the connection title. The first connection opens directly in the editor. If you see a connections list instead, click **Add connection** first.

**4.** Use the following SPL for the search:

```text
index=netops sourcetype="solarwinds:alert:hec"
```

**5.** Click **Validate** to load the available source fields. Use standard validation; AI validation is not required.

**6.** Open **Search time range** and select **Relative**. Set **Earliest** to `5` **Minutes Ago**, keep **No snap-to** and **Latest: Now**, then click **Apply**. The control should show **Last 5 minutes**.

{{% notice style="Info" %}}
Validation confirms the search is returning SolarWinds events before saving the connection

![Validate Connection](../../images/solarwinds-validate.webp?width=40vw)
{{% / notice %}}

**7.** For **Signature**, keep **Composition**, remove the existing token, and select **Field: title**.

{{% notice style="info" %}}
Select field references from the dropdown. Do not add the text `Field: title` as a new literal value. Apply this same approach to the other field mappings below.
{{% /notice %}}

{{% notice style="Info" %}}
The **Signature** describes the alert type. Mapping it consistently helps identify repeated alerts.

![Signature](../../images/solarwinds-signature.webp?width=40vw)
{{% / notice %}}

**8.** For **Severity ID**, select **Mapping rule** and **Value case mapping**.

**9.** Set the first condition to **Field: severity_id** **is equal to (not case sensitive)** `1`, then select **Normal** for **then use**.

**10.** Complete the mapping below. Edit existing rows and use **+** to add rows as needed. Use **Field: severity_id** and **is equal to (not case sensitive)** in every condition. Choose each severity from the existing options, rather than adding it as a **New value**.

| Source value | Then use |
| --- | --- |
| `1` | **Normal** |
| `2` | **Low** |
| `3` | **Medium** |
| `4` | **High** |
| `5` | **Critical** |
| Default | **Info** |

{{% notice style="Info" %}}
Map SolarWinds severity values to the ITSI severity scale so episodes display the correct priority

![Severity ID Mapping](../../images/solarwinds-severity.webp?width=40vw)
{{% / notice %}}

**11.** For **Subcomponent**, keep **Mapping rule** > **Coalesce**. Replace **Field: subcomponent** with **Field: vendor_region**, and leave the default `-` unchanged.

{{% notice style="Info" %}}
The subcomponent field links each SolarWinds alert to its corresponding site, enabling cross-vendor correlation

![Subcomponent](../../images/solarwinds-subcomponent.webp?width=40vw)
{{% / notice %}}

**12.** Expand **Additional field options**. For **Description**, select **Composition**, remove any existing token, and select **Field: signature**. Leave the other template mappings unchanged.

{{% notice style="Info" %}}
Additional fields provide extra context visible when reviewing episodes in ITSI

![Additional Fields](../../images/solarwinds-additional-fields.webp?width=40vw)
{{% / notice %}}

**13.** Before enabling throttling, select **Last 24 hours** under **Preview alerts from**, click **Preview results**, and expand an alert. Check the transformed values:

| Field | Expected value |
| --- | --- |
| `signature` | The source `title`, such as `High CPU Utilization` |
| `subcomponent` | The site name from `vendor_region`, such as `Store-SJC12` |
| Severity | The mapped value from the table above; source value `1` becomes **Normal** |

**14.** Under **Schedule**, set **Run Every** to **minute**.

**15.** Under **Association**, add the `NY HQ`, `Store-SJC10`, and `Store-SJC12` services. Imported service names may include an ID in parentheses; select the matching site name. Leave **Entity Lookup Field** blank.

**16.** Turn on **Enable throttling**, set **Suppress period** to `1` minute, and leave **Throttle incoming events with same severity** unchecked.

Keep the suppression period at one minute for this workshop. A longer period can suppress the scenario's recovery alerts and leave an episode unresolved. Keep the event fingerprint unchanged so the aggregation policy can recognize recovery of the same alert type.

{{% notice style="info" %}}
Throttling adds `earliest=-1m latest=now` to the search and makes **Search time range** read-only. A preview may be empty during the scenario's healthy period because the search now looks back only one minute. Selecting a wider preview time range does not override these search modifiers.
{{% /notice %}}

![SolarWinds schedule, service association, and throttling](../../images/solarwinds-save-activate.webp?width=40vw)

**17.** Click **Save and activate**. Confirm that `Solarwinds Alerts` is **Active**.

{{% notice style="Primary" title="Nice Job!" %}}
SolarWinds alerts are now flowing into ITSI alongside Catalyst Center events. Both sources are normalized and ready to be correlated.

In the next section you will build a custom NEAP to group alerts from both vendors into a single episode per site.
{{% / notice %}}

{{% /exercise %}}
