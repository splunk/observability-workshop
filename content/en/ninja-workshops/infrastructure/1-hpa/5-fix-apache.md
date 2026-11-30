---
title: Fix Apache Issue
linkTitle: 5. Fix Apache Issue
weight: 5
---

## 1. Kubernetes Resources

Especially in production Kubernetes clusters, CPU and memory are precious resources. Cluster operators normally require you to specify the CPU and memory your Pod needs so the scheduler can place it on a Node with sufficient capacity.

You do this by adding a `resources` section to the container specification:

```yaml
resources:
  limits:         # Maximum amount of CPU & memory for peak use
    cpu: "8"      # Maximum of 8 CPU cores allowed at peak use
    memory: "6Mi" # Maximum allowed 6 MiB of memory
  requests:       # Expected amount of CPU & memory for normal use
    cpu: "6"      # Requesting 6 CPU cores
    memory: "4Mi" # Requesting 4 MiB of memory
```

More information can be found here: [**Resource Management for Pods and Containers**](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/)

If a container exceeds its memory `limit`, Kubernetes terminates and restarts it (`OOMKilled`) to protect other workloads on the Node.

If there is not enough unallocated CPU or memory on any Node to satisfy a Pod's `requests`, the scheduler leaves the Pod in `Pending` state until capacity becomes available.

## 2. Fix the CPU Request

{{% exercise title="Lower the CPU request and limit" %}}

Before making changes, check **Alerts & Detectors** in Splunk Observability Cloud to see which detector has fired for the `apache` namespace (you can also see this in Kubernetes Navigator and Log Observer).

Edit `~/workshop/k3s/apache-hpa.yaml` to reduce the CPU resources:

```bash
vim ~/workshop/k3s/apache-hpa.yaml
```

Find the `resources` section and set the CPU limit to `1` and the CPU request to `0.5`:

```yaml
resources:
  limits:
    cpu: "1"
    memory: "6Mi"
  requests:
    cpu: "0.5"
    memory: "4Mi"
```

Save the file (press `Esc`, then `:wq!`).

Apply the updated manifest — `spec.template` on a StatefulSet is mutable, so `kubectl apply` updates it directly using its `RollingUpdate` strategy:

```bash
kubectl apply -f ~/workshop/k3s/apache-hpa.yaml -n apache
```

Validate the changes have been applied:

```bash
kubectl describe statefulset apache-hpa -n apache
```

Watch the pod status in your terminal (`kubectl get pods -n apache`) and in Splunk Observability Cloud.

{{< quiz question="After fixing the CPU request, why does the apache-hpa-0 pod fail to stay healthy?" >}}
{{< quiz-option >}}The 0.5 CPU request is still too large for the node.{{< /quiz-option >}}
{{< quiz-option correct=true >}}The 6Mi memory limit is too low for Apache, so the container hits OOMKilled and enters CrashLoopBackOff.{{< /quiz-option >}}
{{< quiz-option >}}The Apache Service is listening on the wrong port.{{< /quiz-option >}}
{{< quiz-feedback >}}
Once the CPU request is lowered, the pod can be scheduled onto the node — only to immediately exceed its `6Mi` memory limit (`OOMKilled`), so it restarts repeatedly and Apache metrics drop out.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

## 3. Fix the Memory Limit

{{% exercise title="Increase the memory request and limit" %}}

Edit the StatefulSet live to give Apache enough memory to run under load:

```bash
kubectl edit statefulset apache-hpa -n apache
```

Update the `resources` section to match:

```yaml
resources:
  limits:
    cpu: "1"
    memory: 32Mi
  requests:
    cpu: 500m
    memory: 16Mi
```

Save and exit (`Esc`, then `:wq!`). Kubernetes will roll out a new `apache-hpa-0` pod with the updated memory limits automatically.

Verify the pod is **Running** and healthy:

```bash
kubectl get pods -n apache
kubectl describe statefulset apache-hpa -n apache
```

Confirm in the **Apache web servers (OTel) Navigator** that metrics are now flowing steadily.

{{% /exercise %}}
