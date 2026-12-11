---
title: Install the AppDynamics Platform
linkTitle: 3. Install the Platform
weight: 3
archetype: chapter
time: 45 minutes
description: Configure globals and start the core services. A license file on the node is applied as the services start.
draft: false
---

On node 1, set the names and keys the install reads, then start the platform. A license file already on the node is applied to the Controller and EUM as the services start.

The addresses in this chapter are placeholders. They will be replaced with the public IPs and hostnames of your workshop instances.

| Step | Where | Why |
|---|---|---|
| Configure globals and secrets | Node 1 | Names the Controller and sets its keys |
| Start the services | Node 1 | Confirms the cluster and globals, installs the core services, checks they are up, and logs in to the Controller |
