---
title: 5. Update the Application
weight: 5
description: Pull the latest ShopEasy code from GitHub and restart it.
draft: false
---

ShopEasy comes from GitHub, not from the Splunk Show image, so it can change between workshops. When your instructor asks you to update, stop it, pull the latest code, rebuild, and start it again:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
cd ~/observability-workshop/workshop/appd-ova/shopeasy
bin/stop.sh
git pull
bin/install-prereqs.sh
bin/setup.sh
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
Already up to date.
openjdk version "17.0.21.1" 2026-11-17
Apache Maven 3.8.7
Google Chrome 159.0.8154.112
mysql  Ver 8.0.46-0ubuntu0.24.04.6 for Linux on x86_64 ((Ubuntu))
Prerequisites installed. Next: configure config/shopeasy.env, then bin/setup.sh
Trusting the certificate served by 54.81.60.36.nip.io:443
Certificate was added to keystore
Imported 1 Controller certificate(s) into /home/splunk/observability-workshop/workshop/appd-ova/shopeasy/agent/conf/cacerts.jks
Building services
Creating the load driver's Python environment
Setup complete. Next: bin/start.sh, then bin/load-start.sh
```

{{% /tab %}}
{{< /tabs >}}

`bin/install-prereqs.sh` is safe to run again. It installs anything a new version needs, such as MySQL, and leaves the rest alone. Your `config/shopeasy.env` and the downloaded agents stay in place, because Git doesn't track them. `bin/setup.sh` only downloads an agent that isn't there yet, such as the machine agent on a server set up before ShopEasy included it. It trusts the Controller certificate again and rebuilds the services.

To move to the newest agent releases, delete the old ones before `bin/setup.sh`, so it downloads them again:

``` bash
bin/stop.sh
rm -rf agent machine-agent downloads
bin/setup.sh
bin/start.sh && bin/load-start.sh
```

The node names stay the same, so the Controller keeps the same tiers and nodes after an update.
