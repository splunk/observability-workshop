---
title: Getting Started
linkTitle: 1. Getting Started
weight: 1
archetype: chapter
time: 15 minutes
description: Your workshop environment, how to reach it, and first login on each server.
draft: true
---

## Your environment

Your instructor will give you four instances. Each one has a Splunk Show host name in the form `i-<instance-id>.splunk.show`:

| Instance | Role | Login user |
|---|---|---|
| Utility server (`show-demo-i-...`) | Runs the ShopEasy sample application and its load generator | `splunk` |
| VA node 1 (`appd-va-i-...`) | Primary node; you run most commands here | `appduser` |
| VA node 2 (`appd-va-i-...`) | Cluster member | `appduser` |
| VA node 3 (`appd-va-i-...`) | Cluster member | `appduser` |

Write down each instance's **public IP** and **private IP**. You'll use the public IPs from your laptop and the private IPs between the servers.

{{% notice title="Note" style="info" icon="info-circle" %}}
The utility server can't reach the VA nodes on their public IPs. From the utility server, always use the nodes' private IPs.
{{% /notice %}}

## Connect over SSH

All four servers run SSH on port **2222**, not 22.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
ssh -p 2222 appduser@<NODE1_PUBLIC_IP>
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
appduser@<NODE1_PUBLIC_IP>'s password:
Welcome to Ubuntu 24.04.4 LTS (GNU/Linux 6.8.0-137-generic x86_64)
appduser@appd-va-i-0aebedc43280a0d55:~$
```

{{% /tab %}}
{{< /tabs >}}

If your network blocks port 2222, use the browser-based **Web SSH** for the utility server at `https://i-<util-instance-id>.splunk.show:7469`, then SSH from there to the nodes' private IPs.

## First login on the VA nodes

The first time you log in as `appduser`, the password is `changeme` and you must change it immediately. Do this on **all three** nodes.

The nodes enforce a strict password policy, even for `sudo`:

- At least **14 characters**.
- At least one uppercase letter, one lowercase letter, one digit and one symbol.
- No more than **3** repeated or sequential characters in a row (`aaaa` or `1234` are rejected).

{{% notice title="Tip" style="primary" icon="lightbulb" %}}
Use the same new password on all three nodes. `appdctl cluster init` asks for it several times.
{{% /notice %}}

## Find each node's private IP

Run this on each VA node and note the result:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
hostname -I | awk '{print $1}'
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
172.31.39.235
```

{{% /tab %}}
{{< /tabs >}}

## Check the node is healthy

On each node, confirm the appliance's boot tasks finished:

``` bash
appdctl show boot
```

Every task should show `Succeeded`.
