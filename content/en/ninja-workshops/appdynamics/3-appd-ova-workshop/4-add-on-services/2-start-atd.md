---
title: 2. Start Automated Transaction Diagnostics
weight: 2
description: Install Automated Transaction Diagnostics with appdcli start atd small.
draft: false
---

Do this on **node 1**, after AIOps is up. Transaction Diagnostics doesn't depend on AIOps, so you can also do this first or in any order. The workshop follows this order only to start one add-on at a time.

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
Helmfile summary
  Completed successfully
  Time taken: 3s
Services started successfully.
ConfigMap atd-bootstrap-configmap created successfully.
ConfigMap atd-bootstrap-configmap updated successfully.
Waiting for container associated with job atd-bootstrap-<id>: Unknown.
Pod for job atd-bootstrap-<id> is in state: Running.
ConfigMap atd-bootstrap-configmap deleted after container creation.
```

{{% /tab %}}
{{< /tabs >}}

Transaction Diagnostics needs two Controller Settings changed. You don't change them yourself: the Transaction Diagnostics install includes a bootstrap job that sets them for you. Its pod runs in the `cisco-controller` namespace and finishes a few seconds after the command returns. After that, these two show in the Administration Console under **Controller Settings**:

| Name | Value |
|---|---|
| `atd.onprem.enabled` | `true` |
| `metrics.min.retention.period` | `20` |

`metrics.min.retention.period` is hours. `20` is what Transaction Diagnostics needs. The Controller's own default is `4`. Open `https://<NODE1_PUBLIC_IP>.nip.io/controller/admin.jsp` as `root` if you want to see them. For the example environment that URL is `https://54.81.60.36.nip.io/controller/admin.jsp`.

The pods are in `cisco-atd`. The two that stay up are `snapshot-analyze` and `ds-sa-svc`. The `atd-bootstrap` pod in `cisco-controller` shows `Completed` once the settings write from above is done.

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
| Automated Transaction Diagnostics       | Success       |
```

{{% /tab %}}
{{< /tabs >}}

`appdcli status application` checks that `snapshot-analyze` and `ds-sa-svc` are Ready. The service answers at `https://<NODE1_PUBLIC_IP>.nip.io/controller/snapshotanalyze/version` with its version. For the example environment that URL is `https://54.81.60.36.nip.io/controller/snapshotanalyze/version`. It needs a Controller login. Open it in the browser after you log in to the Controller, or pass the admin user to `curl`. Without a login it returns HTTP 500.

``` bash
curl -sk -u 'admin@customer1:<ADMIN_PASSWORD>' https://<NODE1_PUBLIC_IP>.nip.io/controller/snapshotanalyze/version
```

If the bootstrap pod ends in `Error` instead of `Completed`, run `appdcli start atd small` again. Keep `small` on that command too.
