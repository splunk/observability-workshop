---
title: 4. Start the MCP Servers
weight: 4
description: Install the Virtual Appliance and AppDynamics MCP servers with appdcli start mcp small.
draft: false
---

Do this on **node 1**, after the Secure Application steps.

The command is still `appdcli start <service> <profile>`. The service this time is `mcp`. The profile is `small`, the same size you used for `appd`, `aiops`, `atd`, and `secureapp`. Pass `small` every time. This one command installs both Model Context Protocol servers: the Virtual Appliance server and the AppDynamics server.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli start mcp small
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Services started successfully.
```

{{% /tab %}}
{{< /tabs >}}

The command usually finishes in about a minute. The pods are in `cisco-mcp`. `appdynamics-va-mcp` and `appdynamics-mcp` each run two pods.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
kubectl get pods -n cisco-mcp
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
NAME                                             READY   STATUS
appdynamics-mcp-deployment-665978b9d9-wfs5t      1/1     Running
appdynamics-mcp-deployment-665978b9d9-xl2pj      1/1     Running
appdynamics-va-mcp-deployment-7bc46ffd8b-gn5gm   1/1     Running
appdynamics-va-mcp-deployment-7bc46ffd8b-wvk2b   1/1     Running
```

{{% /tab %}}
{{< /tabs >}}

Wait until those pods are `Running`, then check the status. **VA Model Context Protocol** and **AppDynamics Model Context Protocol** should both be `Success`. Anomaly Detection / Root Cause Analysis, Automated Transaction Diagnostics, and the core rows stay `Success`. Cisco Secure Application stays `Failed` if its feed hasn't been processed yet. AI Insights and Log Connect stay `Not Installed` until their own steps.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli status application
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
| VA Model Context Protocol               | Success       |
+-----------------------------------------+---------------+
| AppDynamics Model Context Protocol      | Success       |
```

{{% /tab %}}
{{< /tabs >}}

`appdcli status application` checks the Virtual Appliance server at `https://<NODE1_PUBLIC_IP>.nip.io/va-mcp/health` and the AppDynamics server at `https://<NODE1_PUBLIC_IP>.nip.io/appdynamics-mcp/health`. A healthy answer is HTTP 200. For the example environment those URLs are `https://54.81.60.36.nip.io/va-mcp/health` and `https://54.81.60.36.nip.io/appdynamics-mcp/health`.
