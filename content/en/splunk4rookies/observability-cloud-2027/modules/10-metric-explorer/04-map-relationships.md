---
title: 4. Map Relationships
weight: 4
---

## Using entity relationships to uncover coverage gaps 

We saw that some useful metrics are **not** on the checkout service entity and we can use the **Relationships** tab to finds the mute instances without knowing the name in advance.

### Open the hierarchy from a checkout pod

{{% notice title="Exercise" style="green" icon="running" %}}

1. We will continue with **Entitie type** -> **Pod** and re-use the Coverage fleet from module 2 with the selected **checkout pod** that we suspect is under-instrumented.
2. We can also re-confirm the pod metrics list includes `container.cpu.usage` and `k8s.container.restarts`.
3. Open the **Relationships** tab.
4. Here we will be able to identify the related **container(s)**,**namespace**, **node**, and **cluster**, **service** and **service instances**.
5. The relationship details default to the active entity - which in this case is the pod. Verify that the details on this view reflect that. If not, expand the 'Pod' tile and click 'make current'.
![metric-explorer](../images/04-relationships.webp)

{{% /notice %}}

### Isolate service instances to find metrics that never reported

Let's now explore the relationshipt further to determine which service instances are un-instrumented or problematic.

{{% notice title="Exercise" style="green" icon="running" %}}

1. Click the related **service** (or host).

2. In the service’s metric list, find the following and note down if available:
   - `container.cpu.usage`
   - `service.request`
![metric-explorer](../images/04-rel-instance1.webp)
![metric-explorer](../images/04-rel-instance1b.webp)

3. Repeat for all the other service instances, noting the availability of the same metrics.
![metric-explorer](../images/04-rel-instance2.webp)
![metric-explorer](../images/04-rel-instance2b.webp)

4. This mapping step has helped us identify the instance that is **not** sending the `service.request` metric which validates our coverage checks from module 3.

{{% /notice %}}

### (Optional) Reframe with 'Make current'

We cal also look at the other **relationship** entities and toggle between them to see what metrics are recorded.

{{% notice title="Exercise" style="green" icon="running" %}}

1. On the node, select **Make current**.
2. This redefines the primary entity to the selected note and displays the associated relationshop mappings.
3. The list of metrics also reflects what that particular entity emits.
4. Feel free to repeat this for the other entity types. You can use the browser **Back** button and confirm you return to the previous entity.

![metric-explorer](../images/04-make-current.webp)
![metric-explorer](../images/04-make-current1.webp)

{{% /notice %}}

#### Knowledge Check

if you searched host specific Metrics for `service.name:checkout` and the results returned empty. Is host metric missing?

{{< details summary="Click here to see the answer" >}}
No. a **host** metric is attached to the related node, not to the service dimension. Relationships is how you find it without guessing the name.
{{< /details >}}

### What you learned

- How to identify **covergage gap** sources for service instance populations
- Why entity-specific metrics may not appear in a other entity types' metric search.
- How 'Make current' toggle shows the relationship mappings of primary and related entities without having to change filters.