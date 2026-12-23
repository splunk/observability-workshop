---
title: 3. Build and Run
weight: 3
description: Download the Java agent, build ShopEasy, start the services, and start the simulated shoppers.
draft: false
---

Run everything here from `~/observability-workshop/workshop/appd-ova/shopeasy` on the utility server.

## Set up

`bin/setup.sh` does the one-time work. It takes one to three minutes.

- Downloads the latest AppDynamics Java agent and machine agent, and unpacks them into `agent/` and `machine-agent/`. Newer agents work with older Controllers, so the latest release is fine with the 26.7 Controller.
- Trusts the Controller's self-signed certificate. It reads the certificate from `APPD_CONTROLLER_HOST` on port 443 and adds it to a truststore for both agents.
- Points the machine agent at the Controller with Server Visibility turned on, so the utility server itself shows up under **Servers**.
- Builds the four services with Maven.
- Creates the Python environment for the load driver.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
bin/setup.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Downloading the latest Java agent
Unpacking AppServerAgent-1.8-26.10.0.38851.zip
Downloading the latest machine agent
Unpacking machineagent-bundle-64bit-linux-26.11.0.5758.zip
Trusting the certificate served by 54.81.60.36.nip.io:443
Certificate was added to keystore
Imported 1 Controller certificate(s) into /home/splunk/observability-workshop/workshop/appd-ova/shopeasy/agent/conf/cacerts.jks
Configured the machine agent in /home/splunk/observability-workshop/workshop/appd-ova/shopeasy/machine-agent
Building services
Creating the load driver's Python environment
Setup complete. Next: bin/start.sh, then bin/load-start.sh
```

{{% /tab %}}
{{< /tabs >}}

## Start the services

`bin/start.sh` starts the machine agent, then the four services with the Java agent, then waits until the web store answers on port 8080.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
bin/start.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Started machine-agent (pid 800102)
Started catalog-service (pid 800186)
Started payment-service (pid 800229)
Started order-service (pid 800289)
Started web-store (pid 800337)
Waiting for the web store on :8080......................... - up
```

{{% /tab %}}
{{< /tabs >}}

## Start the shoppers

`bin/load-start.sh` starts eight headless Chrome shoppers in the background. Each one runs a new journey every few seconds: browse, search, purchase, abandoned cart, declined card, big-ticket purchase, or the product page with a JavaScript error.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
bin/load-start.sh
bin/status.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Load driver started (pid 800815, 8 shoppers); log: /home/splunk/observability-workshop/workshop/appd-ova/shopeasy/logs/load-driver.log
mysql            active
catalog-service  running (pid 800186)     :8081 HTTP 404
payment-service  running (pid 800229)     :8083 HTTP 404
order-service    running (pid 800289)     :8082 HTTP 404
web-store        running (pid 800337)     :8080 HTTP 200
load-driver      running (pid 800815)
machine-agent    running (pid 800102)
```

{{% /tab %}}
{{< /tabs >}}

MySQL should be `active`. The three backend services only serve API paths, so `HTTP 404` on `/` is expected. The web store should show `HTTP 200`.

Follow the shoppers with `tail -f logs/load-driver.log`. Each service writes its own log in `logs/` too.

## Check the Controller

After two or three minutes, open **Applications > ShopEasy** in the Controller. The flow map shows the four tiers, one node each, and the two MySQL databases.

![ShopEasy application flow map](images/shopeasy-flow-map.png)

Select **Servers** in the ShopEasy menu. The utility server is listed under its host name, `show-demo-i-<UTIL_INSTANCE_ID>` on Splunk Show, with **Server Visibility** set to `Yes`. Its CPU, memory, and disk columns fill in within a few minutes. The account-wide **Servers** page under **Main Menu** also lists many entries named by container ID. Those are the VA's own pods, reported by its built-in infrastructure monitoring.

Browser data takes a few more minutes. Under **User Experience > Browser Apps**, `ShopEasy-Web` starts counting requests.

## Stop and start again

| Command | What it does |
|---|---|
| `bin/load-stop.sh` | Stops the shoppers |
| `bin/stop.sh` | Stops the shoppers, the services and the machine agent |
| `bin/start.sh && bin/load-start.sh` | Starts everything again |

The services don't restart on their own after the utility server reboots. Run `bin/start.sh && bin/load-start.sh` again.
