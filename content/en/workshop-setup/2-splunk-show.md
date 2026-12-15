---
title: Using Splunk Show
weight: 2
time: false
---

## Observability Workshop Templates

Splunk Show offers two templates for Observability workshops. Select the one that best fits your needs:

| Workshop Type | Description | Template |   |
| ------------- | ----------- | -------- | - |
| **Splunk4Rookies - Astronomy Shop** | This workshop template is designed for beginners. The template pre-deploys the **OpenTelemetry Collector** and the **Astronomy Shop** application. Attendees only need a browser to participate and complete the workshop. | [**Astronomy Shop**](https://show.splunk.com/template/1147/) | ![Rookies](../images/rookies.webp) |
| **Splunk4Rookies - Online Boutique** | This workshop template is designed for beginners. The template pre-deploys the **OpenTelemetry Collector** and the **Online Boutique** application. Attendees only need a browser to participate and complete the workshop. | [**Online Boutique**](https://show.splunk.com/template/262/) | ![Rookies](../images/rookies.webp) |
| **Splunk4Ninjas - Observability** | This workshop template is tailored for **advanced** users. The template sets up an instance with all necessary tools for hands-on activities. No resources are deployed or running at launch, allowing attendees to configure and deploy as needed. | [**Ninjas**](https://show.splunk.com/template/428/) | ![Ninjas](../images/ninjas.webp) |

{{% notice  style="primary" title="**Ninja Workshops Only**" icon="user-ninja" %}}

Set the **Estimated Participants** to the number of attendees you expect, and match this value in the **O11y Shop Quantity** field.  

{{% /notice %}}

> [!TIP]
> Over-provision by **10% - 20%** to accommodate last-minute attendees.  

---

### Important Configuration Tips

When provisioning your instances, keep the following in mind:

1. **Operating Hours**
   - Set **Operating hours** to **Run always (24/7)**.
   - This prevents the instance from being suspended, which could result in a new IP address and break RUM and Synthetics configurations.

2. **DNS Name**
   - Assign a **DNS name** to the instance(s).
   - This makes it easier to locate and manage environments in Splunk Observability Cloud during the workshop.

3. **Splunk Observability Cloud Realm and SWiPE ID**
   - Select your Splunk Observability Cloud **Realm**.
   - Enter the **SWiPE ID** generated for your workshop.

4. Select the appropriate event type: **Normal Workshop**, **Private Event**, or **Public Event**.

### Event Types

For any user-oriented workshops, the event type is not as critical, as SWIPE will be handling getting users logged in.

For workshops that require each user having their own instance, you can use any of these event types depending on your requirements:

- **Public** will be available to anyone who finds it on the Splunk Show site. Users enroll for an event and are given an instance.
- **Private** will only be available to those you invite, or you can open it up to anyone with the link. Users enroll for an event and are given an instance.
- **Normal** will not provide an event. You can download a csv, but handing out instances will be your responsibility.

For Public and Private events a Cisco account (which anyone can get) is needed to enroll. However there is an option for allowing anonymous enrollment via a Passcode. Be sure to click that option to enable it for users.

See details below for the latest [Splunk Show documentation](https://splunk.show/userguide), as the process may change.

---

### Additional Resources

For more detailed guidance on using Splunk Show, refer to the [**Splunk Show User Guide**](https://splunk.show/userguide).
