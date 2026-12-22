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
| Start Secure Application | Node 1, admin console, Controller UI | Installs Cisco Secure Application with `appdcli start secureapp small`, turns it on for `customer1`, and sets up the vulnerability feed |

<!-- Still to be written:
2. appdcli start log-connect small, appdcli start ai-insights small
4. appdcli status application: every row Success
-->
