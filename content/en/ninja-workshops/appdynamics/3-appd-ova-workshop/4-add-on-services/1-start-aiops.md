---
title: 1. Start AIOps
weight: 1
description: Install Anomaly Detection and Root Cause Analysis with appdcli start aiops small.
draft: false
---

Do this on **node 1**, after the Controller is up.

The command is still `appdcli start <service> <profile>`. The service this time is `aiops`. The profile is `small`, the same size you used for `appd`. Pass `small` every time. This installs Anomaly Detection and Root Cause Analysis.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli start aiops small
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Services started successfully.
```

{{% /tab %}}
{{< /tabs >}}

The command usually finishes in about a minute. The pods in `cisco-aiops` can take a few more minutes. `graph-service-0` is often the last one.

Wait, then check the status. The **Anomaly Detection / Root Cause Analysis** row should be `Success`. The core rows from `appdcli start appd small` stay `Success`. Secure Application, Transaction Diagnostics, and the other add-ons stay `Not Installed` until their own steps.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli status application
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
| Anomaly Detection / Root Cause Analysis | Success       |
```

{{% /tab %}}
{{< /tabs >}}

If that row is `Failed`, the node 1 `nip.io` name is missing from `dnsNames`. That name has to stay in the list, as described in [Configure Globals and Secrets](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/3-install-platform/1-configure-globals/#dnsnames). Add it, then run `appdcli start aiops small` again. Keep `small` on that command too.

`appdcli status application` checks Anomaly Detection at `https://<NODE1_PUBLIC_IP>.nip.io/pi/getStatus`. A healthy answer is JSON with `"statusCode": 200` and every service `"serviceStatus": "UP"`. For the example environment that URL is `https://54.81.60.36.nip.io/pi/getStatus`.
