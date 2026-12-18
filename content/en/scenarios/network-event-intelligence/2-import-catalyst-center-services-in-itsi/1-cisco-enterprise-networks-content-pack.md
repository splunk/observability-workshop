---
title: Install the Cisco Enterprise Networks Content Pack
linkTitle: 2.1 Install the Cisco Enterprise Networks Content Pack
weight: 1
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

The **Cisco Enterprise Networks Content Pack** provides service templates, KPI base searches, and service import modules for Cisco network infrastructure. Installing it gives you the building blocks to discover your sites and monitor their health without creating each object manually.

{{% exercise title="Install the Cisco Enterprise Networks Content Pack" %}}

**1.** In **ITSI**, navigate to **Configuration** > **Data Integrations**.

**2.** Select the **Content library** tab, then **Cisco Enterprise Networks**.

{{% notice style="Info" %}}
The content library lists the available content packs and their installation status. If this pack already shows **Installed**, continue to the next section without reinstalling it.

![Content library showing Cisco Enterprise Networks](../../images/content-library.webp?width=40vw)
{{% /notice %}}

**3.** On **Overview / Objects to install**, review the included objects and click **Next**.

**4.** Turn on **Import as enabled (Optional)**, then click **Next**.

**5.** Leave the object prefix blank and click **Install**. The workshop uses the original object names.

**6.** Confirm that the knowledge objects show **Installed** and the import saved searches show **Enabled**. The **Service import modules** section should include **Cisco Catalyst Center** and **Cisco Meraki**.

![Installed knowledge objects and service import modules](../../images/installation-complete.webp?width=40vw)

{{% notice style="Primary" title="Nice Job!" %}}
The content pack is installed. Continue to the next section to use its **Cisco Catalyst Center** service import module to discover sites and build the service hierarchy.
{{% /notice %}}

{{% /exercise %}}
