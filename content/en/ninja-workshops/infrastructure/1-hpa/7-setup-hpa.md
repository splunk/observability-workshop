---
title: Setup Horizontal Pod Autoscaling (HPA)
linkTitle: 7. Setup HPA
weight: 7
---

In Kubernetes, a `HorizontalPodAutoscaler` automatically updates a workload resource (such as a `Deployment` or `StatefulSet`) to scale the number of Pods to match demand.

Horizontal scaling responds to increased load by adding more Pods. This differs from vertical scaling, which assigns more CPU or memory to existing Pods.

When load decreases and the replica count is above `minReplicas`, the HorizontalPodAutoscaler scales the workload back down.

## 1. Setup HPA

{{% exercise title="Inspect and apply hpa.yaml" %}}

Inspect `~/workshop/k3s/hpa.yaml`:

```bash
cat ~/workshop/k3s/hpa.yaml
```

This manifest creates an HPA targeting the `apache-hpa` StatefulSet:

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: apache-hpa
  namespace: apache
spec:
  maxReplicas: 4
  metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        averageUtilization: 50
        type: Utilization
  - type: Resource
    resource:
      name: memory
      target:
        averageUtilization: 75
        type: Utilization
  minReplicas: 1
  scaleTargetRef:
    apiVersion: apps/v1
    kind: StatefulSet
    name: apache-hpa
```

Once applied, `apache-hpa` autoscales between 1 and 4 pods whenever average CPU utilization exceeds 50% of its request (`500m`) or average memory utilization exceeds 75% of its request (`16Mi`).

Apply the HPA and check its status:

```bash
kubectl apply -f ~/workshop/k3s/hpa.yaml
kubectl get hpa -n apache
```

Open the **Workloads** or **Node Detail** tab in Kubernetes Navigator and watch `apache-hpa` scale out (`apache-hpa-1`, `apache-hpa-2`, `apache-hpa-3`), then check how throughput changes in the **Apache web servers (OTel) Navigator**.

{{% /exercise %}}

## 2. Increase the HPA replica count

{{% exercise title="Raise maxReplicas to 8 and observe cluster limits" %}}

Edit the HPA and increase `maxReplicas` from `4` to `8`:

```bash
kubectl edit hpa apache-hpa -n apache
```

Save and exit (`Esc`, then `:wq!`). After a minute, check the pods in the `apache` namespace (`kubectl get pods -n apache`) and in Kubernetes Navigator.

{{< quiz question="After raising maxReplicas to 8, why do some of the newly created apache-hpa pods stay in Pending?" >}}
{{< quiz-option >}}StatefulSets cannot scale beyond 4 replicas.{{< /quiz-option >}}
{{< quiz-option correct=true >}}Each pod requests 500m CPU, and the cluster node runs out of allocatable CPU before all 8 replicas can be scheduled.{{< /quiz-option >}}
{{< quiz-option >}}The HPA only scales pods up to the number of loadgen replicas.{{< /quiz-option >}}
{{< quiz-feedback >}}
The HPA can request up to 8 replicas, but Kubernetes still cannot schedule pods once the node's allocatable CPU is exhausted by existing workloads and `apache-hpa` CPU requests (`500m` each). Those extra pods stay `Pending` until capacity is added or load drops.
{{< /quiz-feedback >}}
{{< /quiz >}}

{{% /exercise %}}

**Congratulations!** You have completed the workshop.
