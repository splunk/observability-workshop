---
title: 2. Start Automated Transaction Diagnostics
weight: 2
description: Install Automated Transaction Diagnostics with appdcli start atd small.
draft: false
---

Do this on **node 1**, after AIOps is up.

The command is still `appdcli start <service> <profile>`. The service this time is `atd`. The profile is `small`, the same size you used for `appd` and `aiops`. Pass `small` every time. This installs Automated Transaction Diagnostics.

The auth service is already running from `appdcli start appd small`. Transaction Diagnostics uses the `customer1` names in `dnsNames`, as described in [Configure Globals and Secrets](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/3-install-platform/1-configure-globals/#dnsnames).

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli start atd small
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Services started successfully.
ConfigMap atd-bootstrap-configmap created successfully.
ConfigMap atd-bootstrap-configmap updated successfully.
Bootstrap job atd-bootstrap-<id> completed successfully.
ConfigMap atd-bootstrap-configmap deleted after bootstrap job completion.
```

{{% /tab %}}
{{< /tabs >}}

The bootstrap job is what writes the Controller Settings. It finishes in a few seconds. In the Administration Console, under **Controller Settings**, these two are now set:

| Name | Value |
|---|---|
| `atd.onprem.enabled` | `true` |
| `metrics.min.retention.period` | `20` |

`metrics.min.retention.period` is hours. `20` is what Transaction Diagnostics needs. The Controller's own default is `4`. Open `https://<NODE1_PUBLIC_IP>.nip.io/controller/admin.jsp` as `root` if you want to see them. For the example environment that URL is `https://54.81.60.36.nip.io/controller/admin.jsp`.

The pods are in `cisco-atd`. The two that stay up are `snapshot-analyze` and `ds-sa-svc`. A Completed `atd-bootstrap` job is the settings write from above.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
kubectl get pods -n cisco-atd
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
NAME                               READY   STATUS
snapshot-analyze-...               1/1     Running
ds-sa-svc-...                      1/1     Running
```

{{% /tab %}}
{{< /tabs >}}

Wait until both are `Running`, then check the status. The **Automated Transaction Diagnostics** row should be `Success`. Anomaly Detection / Root Cause Analysis and the core rows stay `Success`. Secure Application, Log Connect, and the other add-ons stay `Not Installed` until their own steps.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli status application
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Automated Transaction Diagnostics    Success
```

{{% /tab %}}
{{< /tabs >}}

`appdcli status application` checks that `snapshot-analyze` and `ds-sa-svc` are Ready. The service answers at `https://<NODE1_PUBLIC_IP>.nip.io/controller/snapshotanalyze/version` with its version. For the example environment that URL is `https://54.81.60.36.nip.io/controller/snapshotanalyze/version`.

If the bootstrap job line says it failed, run `appdcli start atd small` again. Keep `small` on that command too.
