---
title: 2. Set the SSH Client Port
weight: 2
description: Make node-to-node SSH use port 2222 so appdctl cluster init can reach the other nodes.
draft: true
---

`sshd` on the nodes listens only on port 2222. `appdctl cluster init` calls `ssh`, `scp` and `ssh-copy-id` without a port, so without this step it tries port 22 and fails.

Run this on **each of the three nodes**. `sudo` asks for your `appduser` password.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
echo 'Port 2222' | sudo tee /etc/ssh/ssh_config.d/01-appd-2222.conf >/dev/null
sudo chmod 644 /etc/ssh/ssh_config.d/01-appd-2222.conf
ssh -G <OTHER_NODE_PRIVATE_IP> | grep ^port
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
port 2222
```

{{% /tab %}}
{{< /tabs >}}

{{% notice title="Don't skip the chmod" style="warning" icon="exclamation-triangle" %}}
The nodes create new files readable only by root. Without `chmod 644`, `appduser` can't read the file and **every** `ssh` command on the node fails with `Can't open user config file ... Permission denied`.
{{% /notice %}}
