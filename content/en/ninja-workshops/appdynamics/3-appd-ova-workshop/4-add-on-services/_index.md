---
title: Install the Add-on Services
linkTitle: 4. Add-on Services
weight: 4
archetype: chapter
time: 40 minutes
description: Install AD/RCA, Transaction Diagnostics, Secure Application, Log Connect and the MCP servers.
draft: false
---

On node 1, start each add-on with `appdcli start <service> <profile>`. The profile is `small` for every one of them.

| Step | Where | Why |
|---|---|---|
| Start AIOps | Node 1 | Installs Anomaly Detection and Root Cause Analysis with `appdcli start aiops small` |
| Start Automated Transaction Diagnostics | Node 1 | Installs Transaction Diagnostics with `appdcli start atd small` |
| Start the MCP servers | Node 1 | Installs the Virtual Appliance and AppDynamics MCP servers with `appdcli start mcp small` |

<!-- Still to be written:
2. appdcli start log-connect small, appdcli start ai-insights small
3. Secure Application (later):
   - appdcli start secureapp small
   - Admin console (/controller/admin.jsp, root) > Account Settings > customer1 > Add property argento.enabled = true
   - Create role "Secure App Administrator" with account-level CONFIG_ARGENTO + VIEW_ARGENTO, assign to admin; wait ~5 minutes
   - appdcli secureapp checkSecureapp
   - Feed: either setDownloadPortalCredentials <email> (check first with the identity-api curl test) or the instructor-provided feed file (setFeedKey + uploadFeed)
   - appdcli secureapp restartFeedProcessing, feedStatus
4. appdcli status application: every row Success
-->
