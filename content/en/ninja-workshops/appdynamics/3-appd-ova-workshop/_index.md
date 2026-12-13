---
title: AppDynamics On-Premises Virtual Appliance
linkTitle: AppD OVA Workshop
weight: 3
time: 4 hours
authors: ["Eli Rodriguez"]
description: Build a three-node Splunk AppDynamics Virtual Appliance (VA 26.7) cluster, install the Controller, EUM, AIOps, Transaction Diagnostics and Secure Application, then monitor a sample e-commerce application end to end.
product:
  - ["APPD", "AppDynamics", "green"]
draft: false
hidden: true
---

## Introduction

The Splunk AppDynamics Virtual Appliance (VA) packages the on-premises AppDynamics platform as a Kubernetes-based appliance. Three VA nodes form a highly available cluster that runs the Controller, End User Monitoring (EUM), Events, Synthetic, and the add-on services: Anomaly Detection and Root Cause Analysis (AD/RCA), Automated Transaction Diagnostics (ATD), Cisco Secure Application, Log Connect, and the AppDynamics MCP servers.

## Workshop Overview

Each attendee gets four Splunk Show instances: one **utility server** and three **VA nodes**. In this workshop you will:

- Prepare the three VA nodes and form a cluster with `appdctl`.
- Configure and install the AppDynamics platform with `appdcli`. A license file already on the nodes is applied to the Controller and EUM as the services start.
- Install the add-on services, including Secure Application and its vulnerability feed.
- Deploy **ShopEasy**, a sample Java e-commerce application with browser monitoring and a Selenium load generator, on the utility server.
- Explore APM, EUM with browser-to-server correlation, AD/RCA, ATD and Secure Application findings in the Controller.

ShopEasy is there so you have an application reporting to your new Controller right away, without setting one up somewhere else. It is small and simple on purpose, with shoppers and a few problems already built in, so you can quickly test what each feature shows.

## Prerequisites

- A laptop with a modern browser and an SSH client.
- Your Splunk Show instance details (provided by your instructor or on the Splunk Show event page).
- Basic Linux command-line experience.
