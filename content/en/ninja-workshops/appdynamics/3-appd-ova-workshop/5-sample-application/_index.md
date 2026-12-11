---
title: Deploy the ShopEasy Sample Application
linkTitle: 5. Sample Application
weight: 5
archetype: chapter
time: 30 minutes
description: Run a Java e-commerce application with APM and browser monitoring on the utility server, and drive it with simulated shoppers.
draft: false
---

<!-- Outline, to be written:
1. ShopEasy services: web-store (8080), catalog (8081), order (8082), payment (8083); Spring Boot 3, Java 17
1a. Get the code: sparse checkout of workshop/appd-ova/shopeasy from github.com/splunk/observability-workshop; "git pull" + bin/setup.sh to update later (not baked into the image)
2. Download the Java agent; bin/setup.sh (truststore with the Controller cert, controller-info.xml, mvn package, Python venv)
3. config/shopeasy.env: Controller host, access key, EUM app key (from the Controller UI)
4. Create the EUM browser app in the Controller; copy the app key
5. bin/start.sh, bin/status.sh
6. bin/load-start.sh (Selenium shoppers: browse, search, purchase, abandoned cart, declined card, big-ticket, robot vacuum JS error)
-->
