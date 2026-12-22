---
title: 1. Check the Platform Health
weight: 1
description: Open the Virtual Appliance health dashboard to see the health of the nodes, services, and license.
draft: false
---

The Virtual Appliance has its own health dashboard, separate from the Controller. It shows the state of the three nodes, every installed service, a seven-day heatmap, and license usage. It is served by the platform UI on **node 1**, port **8443**.

## Restart the platform UI

The platform UI (`appd-os`) checks for the health database only when it starts. On the Splunk Show image that happens at boot, before you ran `appdcli start appd`, so the health pages stay off until the platform UI restarts. Restart it once on **node 1**. This doesn't touch the Controller or any other Kubernetes service.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
sudo systemctl restart appd-os
sudo ls /var/appd-os/health-db-creds.yaml
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
/var/appd-os/health-db-creds.yaml
```

{{% /tab %}}
{{< /tabs >}}

The credentials file appears within a few seconds of the restart. VA 26.7.1 and later retry the connection on their own, so a customer install on a newer build doesn't need this step.

## Open the dashboard

Open `https://<NODE1_PUBLIC_IP>.nip.io:8443/on-premise-health-dashboard/` in your browser and accept the self-signed certificate. For the example environment that's `https://54.81.60.36.nip.io:8443/on-premise-health-dashboard/`.

The login page asks only for an **Admin Password**. Enter the `appduser` Linux password for the node, the one you use for SSH. The Controller `admin` password doesn't work here.

The dashboard uses the node's own `appduser` account because the platform UI runs on the node itself as a system service, independent of every AppDynamics service and of Kubernetes. It doesn't rely on the Controller's users, so you can still log in and check the system when services are stopped, or even when microk8s is down.

The **On Premise Health Dashboard** refreshes every 30 seconds and has four panels:

| Panel | What it shows |
|---|---|
| Infrastructure Status | Cluster health and CPU, memory, and disk for each of the three nodes |
| Splunk AppDynamics Services | Each module, such as Controller, EUM, AIOps, ATD, and MCP. Drill down to its services and pods |
| Deployment Activity | License usage: licensed units and how many are in use |
| Health Heatmap | Hourly health of each module over the last seven days |

Modules you haven't installed yet have no health data, so the overall status can read `UNKNOWN` while every installed module is healthy.

{{% notice title="Failed to load health data" style="warning" %}}
If the dashboard shows "Failed to load health data. Ensure you are logged in and on-prem health APIs are enabled.", the platform UI started before the health database existed. Run `sudo systemctl restart appd-os` on node 1 again, then reload the page.
{{% /notice %}}
