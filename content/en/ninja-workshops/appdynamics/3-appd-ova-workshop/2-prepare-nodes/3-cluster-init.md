---
title: 3. Form the Cluster
weight: 3
description: Run appdctl cluster init from node 1 to join nodes 2 and 3.
draft: true
---

On **node 1 only**, run `cluster init` with the **private IPs** of nodes 2 and 3. It takes about 2 minutes.

You'll be asked for a password three times: once for `ssh-copy-id` to each peer, and once for `sudo`. Each time, enter your `appduser` password.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdctl cluster init <NODE2_PRIVATE_IP> <NODE3_PRIVATE_IP>
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
WARNING: Hostpath storage is enabled and is not suitable for multi node clusters.
Successfully joined the cluster.
Successfully joined the cluster.
Cluster is ready
All 3 nodes are Ready.
Synced /var/appd/config to cluster peers
```

{{% /tab %}}
{{< /tabs >}}

The `Hostpath storage` warning is expected.

Check the result:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdctl show cluster
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
 NODE                         | ROLE  | READY
------------------------------+-------+-------
 appd-va-i-0aebedc43280a0d55  | voter | true
 appd-va-i-0ae3cd1a679537032  | voter | true
 appd-va-i-0c6f73563f2c48bce  | voter | true
```

{{% /tab %}}
{{< /tabs >}}

All three nodes should be `voter` and `READY` set to `true`.

## Fix node 1's registry pod

Node 1's container registry pod came with the image and has a network address the other nodes can't route to. If you skip this, the platform install fails pulling images. On **node 1**, after `cluster init`:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
kubectl -n appd-container-registry delete pod \
  --field-selector spec.nodeName=$(hostname)
kubectl -n appd-container-registry rollout status ds --timeout=120s
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
pod "appd-registry-bh82c" deleted
daemon set "appd-registry" successfully rolled out
```

{{% /tab %}}
{{< /tabs >}}
