---
title: 3. Turn On Dual Mode
weight: 3
description: Restart ShopEasy with OTIG running and the Java agents in dual mode.
draft: false
---

Dual mode is one setting in `config/shopeasy.env`. With `APPD_DUAL_MODE=true`, `bin/start.sh` starts OTIG first, then starts each service with:

- `-Dagent.deployment.mode=dual`, which loads the Splunk OpenTelemetry Java agent next to the AppDynamics agent.
- The OpenTelemetry exporter pointed at OTIG on `localhost:14318`.
- `service.name` set to the service, which becomes the tier, and `appd.app.name` set to `OTEL_APP_NAME`, which becomes the application. The default is `ShopEasy-OTel`. Without it, the OpenTelemetry data would land in the agent's own **ShopEasy** application.

Turn it on and restart ShopEasy:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
grep -q '^APPD_DUAL_MODE=' config/shopeasy.env || echo 'APPD_DUAL_MODE=false' >> config/shopeasy.env
sed -i 's/^APPD_DUAL_MODE=.*/APPD_DUAL_MODE=true/' config/shopeasy.env
bin/stop.sh
bin/start.sh && bin/load-start.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Stopped load-driver
Stopped catalog-service
Stopped payment-service
Stopped order-service
Stopped web-store
Stopped machine-agent
Started machine-agent (pid 1657388)
Started otig (pid 1657420)
Started catalog-service (pid 1657503)
Started payment-service (pid 1657548)
Started order-service (pid 1657585)
Started web-store (pid 1657630)
Waiting for the web store on :8080.................................. - up
Load driver started (pid 1658380, 8 shoppers); log: /home/splunk/observability-workshop/workshop/appd-ova/shopeasy/logs/load-driver.log
```

{{% /tab %}}
{{< /tabs >}}

The services take a little longer to start in dual mode, because each one loads two agents.

## Check OTIG

`bin/status.sh` now has an `otig` line. Its health check should answer `HTTP 200`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
bin/status.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
mysql            active
catalog-service  running (pid 1657503)    :8081 HTTP 404
payment-service  running (pid 1657548)    :8083 HTTP 404
order-service    running (pid 1657585)    :8082 HTTP 404
web-store        running (pid 1657630)    :8080 HTTP 200
load-driver      running (pid 1658380)
machine-agent    running (pid 1657388)
otig             running (pid 1657420)    :13134 HTTP 200
```

{{% /tab %}}
{{< /tabs >}}

Within a minute of the first shoppers, OTIG registers one agent for each tier, plus one for its own monitoring application, `OTIGTelemetry`:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
grep -o '"appd.agent": "[^"]*"' logs/otig.log | sort -u
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
"appd.agent": "show-demo-i-053a003576f5eff06%5Fappd_OTIGTelemetry_OTIG"
"appd.agent": "show-demo-i-053a003576f5eff06_ShopEasy-OTel_catalog-service"
"appd.agent": "show-demo-i-053a003576f5eff06_ShopEasy-OTel_order-service"
"appd.agent": "show-demo-i-053a003576f5eff06_ShopEasy-OTel_payment-service"
"appd.agent": "show-demo-i-053a003576f5eff06_ShopEasy-OTel_web-store"
```

{{% /tab %}}
{{< /tabs >}}

To go back to the Java agent alone, set `APPD_DUAL_MODE=false` and run `bin/stop.sh`, then `bin/start.sh && bin/load-start.sh`. `bin/stop.sh` stops OTIG too.
