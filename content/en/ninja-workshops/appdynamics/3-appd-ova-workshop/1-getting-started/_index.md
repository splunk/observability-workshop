---
title: Getting Started
linkTitle: 1. Getting Started
weight: 1
archetype: chapter
time: 15 minutes
description: Your workshop environment, how to reach it, and first login on each server.
draft: false
---

## Your environment

Your instructor will give you four instances. Each one has a Splunk Show host name in the form `i-<instance-id>.splunk.show`:

| Instance | Role | Login user |
|---|---|---|
| Utility server | Runs the ShopEasy sample application and its load generator | `splunk` |
| VA node 1 | Primary node; you run most commands here | `appduser` |
| VA node 2 | Cluster member | `appduser` |
| VA node 3 | Cluster member | `appduser` |

Once you log in, the shell prompt shows the server's own host name: `show-demo-i-<instance-id>` on the utility server and `appd-va-i-<instance-id>` on the VA nodes. Those names show up in command output later, such as `appdctl show cluster`.

Write down each instance's **host name** and **public IP**. You'll find each node's private IP on the node itself [later on this page](#private-ip).

{{% notice title="Note" style="info" icon="info-circle" %}}
The utility server can't reach SSH on the VA nodes' public IPs. From the utility server, SSH to a node by its `i-<instance-id>.splunk.show` host name. Inside AWS that name resolves to the node's private IP.
{{% /notice %}}

{{% notice title="The utility server is slower to start" style="primary" icon="lightbulb" %}}
The VA nodes usually show **Running** within a few minutes. The utility server can stay at **Starting** (around 49%, "assigning security groups and Splunk Show agents") for 10 to 15 minutes, and Web SSH often works a few minutes before the status changes to Running. Don't stop it while it says Starting. Try its **Web SSH** link instead. Once that page loads and you can log in, the utility server is ready, whatever the status says.
{{% /notice %}}

## Connect over SSH

All four servers run SSH on port **2222**, not 22. How you reach them depends on whether you're on the VPN:

| Where you are | How to connect |
|---|---|
| On the Cisco VPN (CCI VPN, **Splunk** profile) | SSH straight from your laptop to any of the four servers on their public IPs, port 2222 |
| Off the VPN | Open the utility server's **Web SSH** terminal in your browser at `https://i-<util-instance-id>.splunk.show:7469`. From there, SSH to the VA nodes by their `splunk.show` host names, port 2222 |

Direct SSH on port 2222 is not reachable from outside the VPN, so attendees without VPN access use Web SSH for everything.

Web SSH logs you in to the utility server as `splunk`. Splunk Show lists two SSH passwords for the utility server. Use the one under **SSH URL**.

On the VPN, connect to node 1 like this:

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

Off the VPN, from the utility server's Web SSH terminal, connect to node 1 by its host name instead:

``` bash
ssh -p 2222 appduser@i-<node1-instance-id>.splunk.show
```

The first connection to each node asks `Are you sure you want to continue connecting (yes/no/[fingerprint])?`. Type `yes`.

Every shell on these servers, Web SSH included, logs out after 15 minutes at the prompt. Running commands keep going. To turn the timer off, see [SSH Session Times Out]({{< relref "../8-troubleshooting/3-ssh-timeout.md" >}}).

## First login on the VA nodes

The first time you log in as `appduser`, the password is `changeme` and you must change it immediately. After the change, the session ends and you are logged off, so log in again with the new password. Do this on **all three** nodes.

The nodes enforce a strict password policy, even for `sudo`:

- At least **14 characters**.
- At least one uppercase letter, one lowercase letter, one digit and one symbol.
- No more than **3** repeated or sequential characters in a row (`aaaa` or `1234` are rejected).

{{% notice title="Tip" style="primary" icon="lightbulb" %}}
A password that meets the policy is `V4ult#K8s-Lab26`. Use it, or one of your own, and use the same password on all three nodes. `appdctl cluster init` asks for it several times.
{{% /notice %}}

### Optional: log in to the nodes without a password

The `appduser` password is long, and you'll log in to the nodes many times. Installing an SSH key from the utility server on each node lets you log in from the utility server without pasting the password every time. Do this after you've changed the password on all three nodes.

In the utility server's Web SSH terminal, create a key, then copy it to each node. `ssh-copy-id` asks for the `appduser` password once per node.

``` bash
test -f ~/.ssh/id_ed25519 || ssh-keygen -q -t ed25519 -N '' -f ~/.ssh/id_ed25519
for h in i-<node1-instance-id> i-<node2-instance-id> i-<node3-instance-id>; do
  ssh-copy-id -p 2222 appduser@$h.splunk.show
done
```

After that, `ssh -p 2222 appduser@i-<node1-instance-id>.splunk.show` logs straight in. `sudo` on the nodes still asks for the password. On the VPN, you can do the same from your laptop with the nodes' public IPs.

{{% notice title="Run it again after cluster init" style="warning" icon="exclamation-triangle" %}}
`appdctl cluster init` replaces `authorized_keys` on all three nodes, which removes this key. After you [form the cluster](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/2-prepare-nodes/3-cluster-init/), run the `for` loop again. The key already exists, so only the `ssh-copy-id` part runs.
{{% /notice %}}

## Find each node's private IP {#private-ip}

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

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdctl show boot
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
 NAME             | STATUS    | ERROR
------------------+-----------+-------
 firewall-setup   | Succeeded | --
 hostname         | Succeeded | --
 microk8s-setup   | Succeeded | --
 ssh-setup        | Succeeded | --
 storage-setup    | Succeeded | --
 cert-setup       | Succeeded | --
 enable-time-sync | Succeeded | --
```

{{% /tab %}}
{{< /tabs >}}

Every task should show `Succeeded`. The rows can appear in a different order.

If it prints `Socket /var/run/appd-os.sock not found. Bootstrapping maybe in progress.`, the node is still on its first boot. It takes about 25 minutes from when the instances start. Wait a few minutes and run `appdctl show boot` again.

{{% notice title="microk8s-setup failed" style="warning" icon="exclamation-triangle" %}}
If `microk8s-setup` shows `Failed`, the setup's 60 second wait for containerd timed out. Fix it in [microk8s-setup timed out]({{< relref "../8-troubleshooting/1-microk8s-setup.md" >}}) before you continue.
{{% /notice %}}

