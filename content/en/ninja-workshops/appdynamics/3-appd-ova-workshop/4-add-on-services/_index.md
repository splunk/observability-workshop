---
title: Install the Add-on Services
linkTitle: 4. Add-on Services
weight: 4
archetype: chapter
time: 40 minutes
description: Install AD/RCA, Transaction Diagnostics, Secure Application, Log Connect and the MCP servers.
draft: true
---

<!-- Outline, to be written:
1. appdcli start aiops small (AD/RCA); check https://<NODE1_PUBLIC_IP>.nip.io/pi returns 200
2. appdcli start atd small, appdcli start logconnect small, MCP servers (appdynamics-mcp, va-mcp)
3. Secure Application:
   - appdcli start secureapp small
   - Admin console (/controller/admin.jsp, root) > Account Settings > customer1 > Add property argento.enabled = true
   - Create role "Secure App Administrator" with account-level CONFIG_ARGENTO + VIEW_ARGENTO, assign to admin; wait ~5 minutes
   - appdcli secureapp checkSecureapp
   - Feed: either setDownloadPortalCredentials <email> (check first with the identity-api curl test) or the instructor-provided feed file (setFeedKey + uploadFeed)
   - appdcli secureapp restartFeedProcessing, feedStatus
4. appdcli status application: every row Success
-->
