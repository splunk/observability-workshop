---
title: Forgot the Passwords
linkTitle: Forgot the Passwords
weight: 2
description: Read the Controller admin, root, and monitoring agent passwords back from an OVA node.
draft: false
---

The platform removes the plain `secrets.yaml` when it starts and keeps an encrypted copy. If you forgot the passwords you set, read them on any of the three VA nodes.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
helm secrets decrypt /var/appd/config/secrets.yaml.encrypted \
  | yq '.appdController.adminPassword, .appdController.rootPassword, .appdController.monitoringAgentPassword'
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
<admin password>
<root password>
<monitoring agent password>
```

{{% /tab %}}
{{< /tabs >}}

The first line is `appdController.adminPassword`, the Controller UI user `admin`. The second is `appdController.rootPassword`, the admin console user `root`. The third is `appdController.monitoringAgentPassword`.

{{% notice title="Before the platform starts" style="info" icon="info-circle" %}}
Until `appdcli start` runs, the passwords are still in plain `/var/appd/config/secrets.yaml` on node 1. The decrypt command applies after that file has been encrypted.
{{% /notice %}}
