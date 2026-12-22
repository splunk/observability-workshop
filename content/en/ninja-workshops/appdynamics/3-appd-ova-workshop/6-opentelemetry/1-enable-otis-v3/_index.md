---
title: 1. Turn On OTIS v3
weight: 1
description: Set otis.v3.enabled for the Controller and for the customer1 account in the admin console.
draft: false
---

OTIG reports through the Controller's OTIS v3 support. Two switches control whether the Controller shows the OpenTelemetry nodes: one for the whole Controller and one per account. Both are off on a new install, and both have to be on.

| Switch | Where |
|---|---|
| `otis.v3.enabled` | **Controller Settings** in the admin console |
| `otis.v3.enabled` | Account properties of `customer1` in the admin console |

{{% notice title="Use a private window" style="warning" icon="exclamation-triangle" %}}
Open the admin console in an incognito or private browser window. If the browser is already logged in to the Controller as `admin`, `admin.jsp` reuses that session and never shows the `root` login.
{{% /notice %}}

## Controller switch

1. In the private window, open `https://<NODE1_PUBLIC_IP>.nip.io/controller/admin.jsp` and log in with the `root` password, `welcome` unless you changed it.
2. Click **Controller Settings**, and type `otis.v3` in the search box.
3. Change the value of `otis.v3.enabled` to `true` and click **Save** in that row.

    ![otis.v3.enabled set to true in Controller Settings](images/admin-otis-controller.png)

## Account switch

1. Click **Account Settings**, select the **customer1** row, and click **Edit**.
2. Next to **Account properties**, click **Add property**. Enter `otis.v3.enabled` as the name and `true` as the value, then click **Save** at the top. If you did the Secure Application step, `argento.enabled` is already in the list.

    ![customer1 with the otis.v3.enabled property](images/admin-otis-account.png)

Close the private window when you're done.

## What the switches change

OTIG sends data either way. With a switch off, the Controller treats the OpenTelemetry tiers as having no nodes. **Tiers & Nodes** shows `-` for the number of nodes and the tiers don't expand:

![OpenTelemetry tiers with OTIS v3 off](images/tiers-flags-off.png)

With both switches on, each tier shows its node and the Java icon:

![OpenTelemetry tiers with OTIS v3 on](images/tiers-flags-on.png)
