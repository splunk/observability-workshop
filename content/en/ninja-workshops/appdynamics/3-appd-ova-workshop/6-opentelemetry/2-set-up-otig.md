---
title: 2. Set Up OTIG
weight: 2
description: Download the OTIG binary on the utility server, check it, and point it at the Controller.
draft: false
---

Run everything here from `~/observability-workshop/workshop/appd-ova/shopeasy` on the utility server. If `bin/otig-setup.sh` isn't there, [update ShopEasy](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/5-sample-application/5-update/) first.

OTIG ships as a Docker image, a Kubernetes manifest, or a single Linux binary. The binary is the simplest fit for one utility server. `bin/otig-setup.sh`:

- Downloads the OTIG release from [GitHub](https://github.com/signalfx/appd-ingestion-gateway/releases) and checks it against the published checksums.
- Trusts the Controller's self-signed certificate, the same way `bin/setup.sh` does for the Java agent.
- Writes `otig/shopeasy.yaml`, which `bin/start.sh` merges over OTIG's default `collector-config.yaml`.

OTIG reports to the same Controller and account, with the same access key, as the Java agents. It reads them from `config/shopeasy.env`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
bin/otig-setup.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Downloading OTIG v0.166.0
Trusting the certificate served by 54.81.60.36.nip.io:443
OTIG v0.166.0 is ready in /home/splunk/observability-workshop/workshop/appd-ova/shopeasy/otig. Set APPD_DUAL_MODE=true in config/shopeasy.env, then bin/stop.sh and bin/start.sh.
```

{{% /tab %}}
{{< /tabs >}}

## Ports

OTIG is an OpenTelemetry Collector, so its defaults are the usual collector ports: OTLP on `4317` (gRPC) and `4318` (HTTP), and a health check on `13133`. ShopEasy moves OTIG to other ports, and only listens on `localhost`, because only ShopEasy on the same server sends to it.

| Port | OTIG default | ShopEasy's OTIG |
|---|---|---|
| OTLP gRPC | 4317 | 14317 |
| OTLP HTTP | 4318 | 14318 |
| Health check | 13133 | 13134 |

{{% notice title="Splunk Show only" style="info" icon="info-circle" %}}
Splunk Show servers already run a Splunk OpenTelemetry Collector, which Splunk Show uses to monitor its own instances. It holds 4317, 4318, and 13133 on `localhost`, so OTIG can't use them on the utility server. On a customer's server, OTIG can keep its default ports unless another OpenTelemetry Collector is already running there.
{{% /notice %}}

The agents have to send to the same port OTIG listens on. You don't change anything for ShopEasy: `bin/start.sh` points each service's OpenTelemetry agent at OTIG with `OTEL_EXPORTER_OTLP_ENDPOINT=http://localhost:14318`. If you move OTIG to other ports for a customer, set `OTEL_EXPORTER_OTLP_ENDPOINT` on their services to match. Agents that send to the default 4318 would otherwise reach the other collector instead of OTIG.
