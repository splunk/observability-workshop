---
title: Install the AppDynamics Platform
linkTitle: 3. Install the Platform
weight: 3
archetype: chapter
time: 45 minutes
description: Configure globals, start the core services, and license the Controller and EUM.
draft: true
---

<!-- Outline, to be written:
1. Edit /var/appd/config/globals.yaml.gotmpl on node 1:
   - dnsDomain = <NODE1_PUBLIC_IP>.nip.io
   - dnsNames: replace <domain_name> with the node 1 nip.io name (keep the line), then add the node 2/3 nip.io names and customer1.* names
   - controllerKey / eumKey from uuidgen
   - eum.externalUrl, events.externalUrl (/events), aiops.externalUrl (/pi)
2. appdcli start appd small (run in screen; ~3-10 min)
   - If it fails in auth-service-ingress with "auth-mysql-router-... not found", run it again
3. Wait 2-3 minutes, then appdcli status application
4. License: appdcli license controller /var/appd/config/license.lic (Controller restarts, ~9 min), appdcli license eum
5. Log in to https://<NODE1_PUBLIC_IP>.nip.io/controller (admin / welcome) and check License > Summary
-->
