---
title: 1. Remove the Stale Node Record
weight: 1
description: Delete the leftover image-build node from each VA node before forming the cluster.
draft: false
---

Each node's Kubernetes cluster still lists the machine the image was built from, as a node that's **not ready**. Check it:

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
 appd-va-i-03b12bdeed87524ec | 172.31.17.52  | control-plane | voter   | false | true
 appd-va-i-0aebedc43280a0d55 | 172.31.39.235 | control-plane | voter   | true  | true
```

{{% /tab %}}
{{< /tabs >}}

Run this on **each of the three nodes**. It deletes every node except the current one that isn't ready:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
microk8s kubectl get nodes --no-headers \
  | awk -v me="$(hostname)" '$1!=me && $2!="Ready" {print $1}' \
  | xargs -r microk8s kubectl delete node
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
node "appd-va-i-03b12bdeed87524ec" deleted
```

{{% /tab %}}
{{< /tabs >}}

Run `appdctl show cluster` again. It should list only the current node, with `READY` set to `true`.

{{% notice title="Warning" style="warning" icon="exclamation-triangle" %}}
Only run this **before** `appdctl cluster init`. After the cluster forms, a real peer that's briefly down would match too and be deleted.
{{% /notice %}}
