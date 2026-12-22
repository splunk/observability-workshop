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

## How a Virtual Appliance Install Works

Installing the Virtual Appliance takes two major steps.

**1. Deploy the virtual machines.** The customer creates the VA node VMs from the image for their platform:

| Platform | How the nodes are created |
|---|---|
| VMware vSphere | Deploy the OVA template |
| VMware ESXi | Deploy the VA image on the ESXi host |
| KVM | Create the VMs from the VA disk image with the provided scripts |
| Red Hat OpenShift Service on AWS (ROSA) | Run the VMs with OpenShift Virtualization from the QCOW2 image |
| Amazon Web Services | Launch EC2 instances from the VA AMI |
| Microsoft Azure | Create the VMs from the VA VHD |

Each platform has its own steps for networking, storage, and sizing. See [Deploy the Virtual Appliance](https://help.splunk.com/en/appdynamics-on-premises/virtual-appliance-self-hosted/26.7.0/deploy-the-virtual-appliance) for each one.

**2. Prepare the nodes, form the cluster, and install AppDynamics.** Once the VMs are running, the steps are the same on every platform: prepare each node, form the three-node cluster with `appdctl`, install the AppDynamics services with `appdcli`, then add the add-on services such as Anomaly Detection, Transaction Diagnostics, and Secure Application. KVM and ROSA have a few extra setup steps of their own, but they end up in the same place.

**This workshop starts at step 2.** Step 1 is already done for you: your three VA nodes are AWS instances launched from the VA AMI, the same as a customer who has already deployed the VMs on their platform of choice. Everything from here on is what you'd do on any platform.

## Workshop Overview

Each attendee gets four Splunk Show instances: one **utility server** and three **VA nodes**. In this workshop you will:

- Prepare the three VA nodes and form a cluster with `appdctl`.
- Configure and install the AppDynamics platform with `appdcli`. A license file already on the nodes is applied to the Controller and EUM as the services start.
- Install the add-on services, including Secure Application and its vulnerability feed.
- Deploy **ShopEasy**, a sample Java e-commerce application with browser monitoring and a Selenium load generator, on the utility server.
- Send ShopEasy's OpenTelemetry data to the Controller through the OpenTelemetry Ingestion Gateway (OTIG), with the Java agent in dual mode.
- Explore APM, EUM with browser-to-server correlation, AD/RCA, ATD and Secure Application findings in the Controller.

ShopEasy is there so you have an application reporting to your new Controller right away, without setting one up somewhere else. It is small and simple on purpose, with shoppers and a few problems already built in, so you can quickly test what each feature shows.

## Prerequisites

- A laptop with a modern browser and an SSH client.
- Your Splunk Show instance details (provided by your instructor or on the Splunk Show event page).
- Basic Linux command-line experience.
