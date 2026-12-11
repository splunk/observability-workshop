---
title: microk8s-setup Timed Out
linkTitle: microk8s-setup Timed Out
weight: 1
description: Recover a node whose first-boot setup gave up waiting for containerd.
draft: false
---

`microk8s-setup` shows `Failed` when the node's first-boot setup gives up waiting for containerd.

The setup unpacks the appliance images and starts containerd at the same time. It waits **60 seconds** for `snap.microk8s.daemon-containerd.service` to become active. On a busy disk that wait can run out while containerd is still starting, and the script exits. Kubernetes never finishes starting, so later commands such as `appdctl show cluster` fail.

Confirm the timeout in the setup log:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
sudo grep -F "failed to start within 60 seconds" /var/log/microk8s-setup.log
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
>>> ERROR: snap.microk8s.daemon-containerd.service failed to start within 60 seconds
```

{{% /tab %}}
{{< /tabs >}}

If that line is there, rerun the setup. It asks for your `appduser` password. The second run is shorter, because the image archives are already unpacked and containerd is usually already running. It can still take several minutes.

``` bash
sudo /usr/bin/microk8s-setup.sh /var/appd-os/microk8s-setup-done
```

It prints `Importing of images done` partway through and returns to the prompt when it finishes. Confirm the log recorded a completed run:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
sudo grep -F "microk8s setup script completed" /var/log/microk8s-setup.log
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
>>> microk8s setup script completed
```

{{% /tab %}}
{{< /tabs >}}

Confirm the node is ready:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
microk8s kubectl get nodes
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
NAME                          STATUS   ROLES    AGE   VERSION
appd-va-i-0aebedc43280a0d55   Ready    <none>   12m   v1.36.3
```

{{% /tab %}}
{{< /tabs >}}

`appdctl show boot` keeps the original `Failed` until the node reboots, because it reports the result from boot. Reboot, log in again, and run `appdctl show boot`. `microk8s-setup` should now show `Succeeded`.

{{% notice title="A different error" style="warning" icon="exclamation-triangle" %}}
If the log does not contain `failed to start within 60 seconds`, stop and ask your instructor. Rerunning the setup will not fix a different failure.
{{% /notice %}}
