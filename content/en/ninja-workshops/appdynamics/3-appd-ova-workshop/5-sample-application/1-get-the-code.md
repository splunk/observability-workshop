---
title: 1. Get the Code
weight: 1
description: Log in to the utility server, install the prerequisites, and download ShopEasy from GitHub.
draft: false
---

## Log in to the utility server

Connect to the utility server as `splunk`. The password is on your Splunk Show event page. Splunk Show lists two SSH passwords for the utility server. Use the one under **SSH URL**. On the Cisco VPN (CCI VPN, Splunk profile), use SSH on port 2222:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
ssh -p 2222 splunk@<UTIL_PUBLIC_IP>
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
splunk@<UTIL_PUBLIC_IP>'s password:
Welcome to Ubuntu 24.04.5 LTS (GNU/Linux 6.8.0-137-generic x86_64)
splunk@show-demo-i-0cff2997f0aa30e60:~$
```

{{% /tab %}}
{{< /tabs >}}

Off the VPN, open the utility server's **Web SSH** terminal at `https://i-<util-instance-id>.splunk.show:7469` instead. Direct SSH on port 2222 only works from the VPN.

## Download ShopEasy

ShopEasy lives in the workshop's GitHub repository under `workshop/appd-ova/shopeasy`. Clone only that folder:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
cd ~
git clone --depth 1 --filter=blob:none --sparse https://github.com/splunk/observability-workshop.git
cd observability-workshop
git sparse-checkout set workshop/appd-ova/shopeasy
cd workshop/appd-ova/shopeasy
ls
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
README.md  bin  catalog-service  config  load-driver  order-service  payment-service  pom.xml  web-store
```

{{% /tab %}}
{{< /tabs >}}

The rest of this chapter runs from this folder, `~/observability-workshop/workshop/appd-ova/shopeasy`.

## Install the prerequisites

ShopEasy needs Java 17 and Maven to build, MySQL for its catalog and orders, and Python with Google Chrome for the load driver. `bin/install-prereqs.sh` installs them with `sudo`, and creates the two ShopEasy databases with a `shopeasy` user that can only connect from the server itself. It takes about two minutes.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
bin/install-prereqs.sh
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Marking the AppArmor chrome profile unconfined
openjdk version "17.0.21.1" 2026-11-17
Apache Maven 3.8.7
Google Chrome 159.0.8154.112
mysql  Ver 8.0.46-0ubuntu0.24.04.6 for Linux on x86_64 ((Ubuntu))
Prerequisites installed. Next: configure config/shopeasy.env, then bin/setup.sh
```

{{% /tab %}}
{{< /tabs >}}

Current Ubuntu 24.04 updates ship an AppArmor profile that stops Google Chrome from starting, with `libdl.so.2: cannot open shared object file: Permission denied`. The script marks that profile unconfined, which is how upstream AppArmor ships it, and prints the `Marking the AppArmor chrome profile unconfined` line the first time.
