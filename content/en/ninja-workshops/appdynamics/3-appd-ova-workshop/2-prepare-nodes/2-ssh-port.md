---
title: 2. Set the SSH Client Port
weight: 2
description: Point node-to-node SSH at port 2222. Needed only on Splunk Show, which serves SSH on 2222 instead of 22.
draft: false
---

This step is only needed in the Splunk Show environment. Splunk Show runs SSH on port **2222** instead of port 22.

{{% notice title="Installing at a customer site" style="info" icon="info-circle" %}}
The Virtual Appliance's SSH listens on the default port 22, so skip this page and go straight to cluster init. You only need it if the customer has moved SSH to another port. In that case, use their port wherever this page says 2222.
{{% /notice %}}

`appdctl cluster init` calls `ssh`, `scp` and `ssh-copy-id` without a port, so it tries port 22. On these nodes that port is closed, and cluster init cannot reach the other nodes until the SSH client is pointed at 2222.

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
