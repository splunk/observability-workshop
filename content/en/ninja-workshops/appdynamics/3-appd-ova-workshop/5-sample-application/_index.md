---
title: Deploy the ShopEasy Sample Application
linkTitle: 5. Sample Application
weight: 5
archetype: chapter
time: 30 minutes
description: Run a Java e-commerce application with APM and browser monitoring on the utility server, and drive it with simulated shoppers.
draft: false
---

**ShopEasy** is a small online store made of four Spring Boot services on Java 17. Each one runs the AppDynamics Java agent, and the store's pages load the browser agent. A load driver runs headless Chrome shoppers that browse, search, buy, abandon carts, and hit a few built-in problems for you to find later.

| Service | Port | What it does |
|---|---|---|
| `web-store` | 8080 | The store's pages, the session cart, and the AJAX calls |
| `catalog-service` | 8081 | Products, search, and stock, stored in MySQL |
| `order-service` | 8082 | Places orders: reserves stock, authorizes payment, saves the order in MySQL |
| `payment-service` | 8083 | Card authorization |

Everything in this chapter runs on the **utility server** as the `splunk` user, except the two keys you copy from the Controller UI.

| Step | Where | Why |
|---|---|---|
| [Get the code](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/5-sample-application/1-get-the-code/) | Utility server | Downloads ShopEasy from GitHub and installs Java, Maven, and Chrome |
| [Connect it to the Controller](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/5-sample-application/2-controller-keys/) | Controller UI, utility server | Copies the access key and the browser app key into the ShopEasy config |
| [Build and run](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/5-sample-application/3-build-and-run/) | Utility server | Builds the services, starts them with the agent, and starts the shoppers |
| [Turn on Anomaly Detection](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/5-sample-application/4-anomaly-detection/) | Controller UI | Starts training the machine learning models on ShopEasy's traffic |
| [Update the application](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/5-sample-application/5-update/) | Utility server | Pulls the latest ShopEasy code when your instructor asks you to |
