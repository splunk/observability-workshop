---
title: Prepare the Nodes and Form the Cluster
linkTitle: 2. Prepare the Nodes
weight: 2
archetype: chapter
time: 20 minutes
description: Clean up a stale node record, point node-to-node SSH at port 2222, and form the three-node cluster.
draft: false
---

Before the three nodes can form a cluster, each one needs two small fixes, then you run `appdctl cluster init` once from node 1.

| Step | Where | Why |
|---|---|---|
| Remove the stale node record | All three nodes | The image contains a leftover node from the machine it was built on |
| Set the SSH client port to 2222 | All three nodes | Splunk Show only. It serves SSH on 2222 instead of 22, and `cluster init` does not pass a port |
| Form the cluster | Node 1 only | Joins nodes 2 and 3 |
