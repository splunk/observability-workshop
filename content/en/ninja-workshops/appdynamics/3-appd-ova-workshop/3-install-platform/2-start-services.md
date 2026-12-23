---
title: 2. Start the Services
weight: 2
description: Confirm the cluster and globals, then start the core AppDynamics services on node 1.
draft: false
---

Do this on **node 1**. `appdcli start` checks disk space and looks for pods stuck terminating. It does not check that the cluster has three nodes, or that `globals.yaml.gotmpl` was filled in. Those are the checks that stop a bad install, so do them first.

## Confirm the cluster

[Form the Cluster](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/2-prepare-nodes/3-cluster-init/) should already show three voters. Check it again:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdctl show cluster
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
 NODE                        | INTERNAL IP   | K8S ROLE      | HA ROLE | READY | SCHEDULABLE
-----------------------------+---------------+---------------+---------+-------+-------------
 appd-va-i-0ae3cd1a679537032 | 172.31.80.236 | control-plane | voter   | true  | true
 appd-va-i-0aebedc43280a0d55 | 172.31.39.235 | control-plane | voter   | true  | true
 appd-va-i-0c6f73563f2c48bce | 172.31.6.34   | control-plane | voter   | true  | true
```

{{% /tab %}}
{{< /tabs >}}

All three nodes should show `HA ROLE` `voter` and `READY` `true`. Stop here if a node is missing or `READY` is `false`.

## Confirm globals.yaml.gotmpl

The file is the one you edited in [Configure Globals and Secrets](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/3-install-platform/1-configure-globals/). Three things still go wrong often enough to check.

The only leftover `<domain_name>` is the hybrid schema registry URL. `<controller_key>` and `<eum_key>` should be gone.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
grep -E '<domain_name>|<controller_key>|<eum_key>' /var/appd/config/globals.yaml.gotmpl
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
    externalUrl: https://<domain_name>/schemaregistry
```

{{% /tab %}}
{{< /tabs >}}

`enableIngressHttp` and `hybrid.enable` stay `false`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
grep '^enableIngressHttp:' /var/appd/config/globals.yaml.gotmpl
grep -A1 '^hybrid:' /var/appd/config/globals.yaml.gotmpl
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
enableIngressHttp: false
hybrid:
  enable: false
```

{{% /tab %}}
{{< /tabs >}}

`dnsDomain` and the `dnsNames` entry after `localhost` are the same node 1 `nip.io` name. The example below is from one running environment. Yours uses your node 1 public IP.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
grep -E '^dnsDomain:|^  - ' /var/appd/config/globals.yaml.gotmpl | head -3
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
dnsDomain: 54.81.60.36.nip.io
  - localhost
  - 54.81.60.36.nip.io
```

{{% /tab %}}
{{< /tabs >}}

On Splunk Show, two earlier steps also have to be done or the start fails pulling images or copying config. Node 1's registry pod was recreated in [Form the Cluster](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/2-prepare-nodes/3-cluster-init/), and node-to-node SSH uses port 2222 from [Set the SSH client port](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/2-prepare-nodes/2-ssh-port/). A real install skips both.

## Confirm the license file

`/var/appd/config/license.lic` should already be on node 1. The start copies that file into the Controller. The Controller and EUM apply it from there. Do not open the file.

If the file is missing, continue. The Controller starts unlicensed. Once you obtain a license file, you can apply it later.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
ls -l /var/appd/config/license.lic
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
-rw-r----- 1 appduser appduser <size> <date> /var/appd/config/license.lic
```

{{% /tab %}}
{{< /tabs >}}

The size and date will differ. `ls` prints `No such file or directory` when the file is not there.

## Start the services

The command is `appdcli start <service> <profile>`.

`<service>` is which set of services to install. `appd` is the core platform: the Controller, Events, EUM, Synthetic, and the metrics services. That set also starts the Kubernetes operators. Later steps use the same command with another service name, such as `aiops`, `secureapp`, or `atd`.

`<profile>` is the size: `small`, `medium`, `large`, or `xlarge`. `small` is the size for this three-node workshop. The command reads `/var/appd/config/globals.yaml.gotmpl` and `secrets.yaml`, and copies that config to the other nodes. It usually takes about 8 minutes and can take 10. While it runs it prints a progress line for each step, so the output is longer than the example below. Keep the SSH session open until it finishes. A quiet prompt still logs out after 15 minutes. That fix is in [SSH session times out](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/8-troubleshooting/3-ssh-timeout/).

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli start appd small
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
...
Helmfile summary
  Completed successfully
...
Overall: 46/50 complete | Success: 46 | Failed: 0 | Running: 0 | Pending: 4
Phase: Auth 4/4 complete | Failed: 0
Helmfile summary
  Completed successfully
  Time taken: 6m 21s
Kubernetes operators started successfully.
Services started successfully.
```

{{% /tab %}}
{{< /tabs >}}

{{% notice title="auth-service-ingress failed" style="warning" icon="exclamation-triangle" %}}
If the command fails in `auth-service-ingress` with `pods "auth-mysql-router-..."` not found, run `appdcli start appd small` again. The router pod comes up on its own. The install hook lost track of it. This is a known race in the start script.
{{% /notice %}}

## Confirm the services are up

The services keep starting after `Services started successfully`. For the next 10 to 15 minutes, Controller, Metrics Reader, Synthetic, and Data Ingestion can show `Failed` until their pods are ready. Run the status command every few minutes until those rows become `Success`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli status application
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
+-----------------------------------------+---------------+
|                 Service                 |    Status     |
+=========================================+===============+
| Controller                              | Success       |
+-----------------------------------------+---------------+
| Events                                  | Success       |
+-----------------------------------------+---------------+
| EUM Collector                           | Success       |
+-----------------------------------------+---------------+
...
+-----------------------------------------+---------------+
| Anomaly Detection / Root Cause Analysis | Not Installed |
+-----------------------------------------+---------------+
| Cisco Secure Application                | Not Installed |
+-----------------------------------------+---------------+
```

{{% /tab %}}
{{< /tabs >}}

The command prints one row per service. The sample above is shortened. `appdcli ping` is the old command. It prints a warning and tells you to use `status application`.

These rows should be `Success`:

- Controller
- Events
- EUM Collector, EUM Aggregator, and EUM Screenshot
- Synthetic Shepherd, Synthetic Scheduler, and Synthetic Feeder
- Metrics Reader, and Metrics Rollup and Purger
- Data Ingestion
- Monitoring Agent

These rows should be `Not Installed`. This step only started `appd`. The add-ons are later steps:

- Anomaly Detection / Root Cause Analysis
- Cisco Secure Application
- Automated Transaction Diagnostics
- AI Insights / AI Assistant
- Log Connect
- VA Model Context Protocol
- AppDynamics Model Context Protocol

The status command checks health URLs and a few pods. This command lists anything that is still starting or stuck. `Completed` jobs are finished install tasks, so they are filtered out.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
kubectl get pods -A | grep -vE 'Running|Completed'
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
NAMESPACE   NAME   READY   STATUS   RESTARTS   AGE
```

{{% /tab %}}
{{< /tabs >}}

A column header and no other lines means every pod is `Running` or `Completed`. A line under the header is a pod to look at. `CrashLoopBackOff`, `Error`, `Pending`, and `ImagePullBackOff` are the statuses that matter.

## Log in to the Controller

Open this URL in a browser. `<NODE1_PUBLIC_IP>.nip.io` is the `dnsDomain` you set. For the example environment the URL is `https://54.81.60.36.nip.io/controller`.

``` text
https://<NODE1_PUBLIC_IP>.nip.io/controller
```

The browser warns about the self-signed certificate. Continue past that warning.

The user is `admin`. The password is `welcome`, unless you changed `appdController.adminPassword` in [secrets.yaml](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/3-install-platform/1-configure-globals/#secretsyaml). There is no account field. The tenant is `customer1`.

If `/var/appd/config/license.lic` was on node 1, open the license page. Select the **admin** menu at the top right, then **License**. The page lists the licenses and their expiration dates.
