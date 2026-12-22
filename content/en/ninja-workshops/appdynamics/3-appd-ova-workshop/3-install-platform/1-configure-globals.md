---
title: 1. Configure Globals and Secrets
weight: 1
description: Set the host names and Controller/EUM access keys the platform install reads, on node 1.
draft: false
---

Do this on **node 1**, before you start the platform. Both files are in `/var/appd/config/`.

The addresses in the examples are placeholders. They stand in for the public IPs and hostnames of your three VA instances, and will be filled in with those values.

## secrets.yaml

Open `/var/appd/config/secrets.yaml`. Every key already has a default value. The only placeholders are `OPENAI_API_KEY` and `AZURE_OPENAI_API_KEY` under `aiassistant`, and those are only for the AI Assistant. Leave those two as they are.

Leave the passwords as they are, or change them. The ones you log in with are:

- `appdController.adminPassword`, the Controller UI user `admin`
- `appdController.rootPassword`, the admin console user `root`
- `appdController.monitoringAgentPassword`, which should stay the same as the admin password

On a customer install, set these to the customer's desired passwords. Write down every password you change. You need them to log in, and the platform does not show them again.

If you forget them, run this on any of the VA nodes:

``` bash
helm secrets decrypt /var/appd/config/secrets.yaml.encrypted \
  | yq '.appdController.adminPassword, .appdController.rootPassword, .appdController.monitoringAgentPassword'
```

The three lines are the admin password, the root password, and the monitoring agent password. The same steps are in [Forgot the passwords](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/8-troubleshooting/2-forgot-passwords/).

## globals.yaml.gotmpl

Back up the file, then edit `/var/appd/config/globals.yaml.gotmpl`:

``` bash
cp -p /var/appd/config/globals.yaml.gotmpl /var/appd/config/globals.yaml.gotmpl.bak
```

`<NODE1_PUBLIC_IP>`, `<NODE2_PUBLIC_IP>` and `<NODE3_PUBLIC_IP>` are the public IPs you wrote down in [Your environment](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/1-getting-started/#your-environment).

### dnsDomain

Set `dnsDomain` to node 1's public IP followed by `.nip.io`:

``` yaml
dnsDomain: <NODE1_PUBLIC_IP>.nip.io
```

On a customer install, `dnsDomain` is the hostname of the load balancer or reverse proxy in front of the appliance. A load balancer across all three nodes is recommended, and it should terminate the TLS certificate. The DNS record for that hostname has to cover the tenant hosts under it, such as `customer1` and `customer1-tnt-authn`, so it is a wildcard pointing at the load balancer. If the customer has no load balancer or reverse proxy, create a DNS entry for that hostname pointing at node 1.

This workshop has no load balancer and no DNS zone. `nip.io` is a public DNS service that resolves any name ending in an IP address back to that IP, so `<NODE1_PUBLIC_IP>.nip.io`, `customer1.<NODE1_PUBLIC_IP>.nip.io` and `customer1.auth.<NODE1_PUBLIC_IP>.nip.io` all answer with node 1's public IP. Nothing has to be registered for those names.

### dnsNames

The stock list is `- localhost`, then `- <domain_name>`, then a `{{ range ... nip.io }}` loop. Keep `localhost` and keep the loop. Replace the `<domain_name>` line with node 1's `nip.io` name. Add the other names under it, one hostname per line, with the same indent as `- localhost`.

Run this on **each** node. The first command prints that node's private AWS name, such as `ip-172-31-39-235.ec2.internal`. Paste it in as `<NODEn_LOCAL_HOSTNAME>`. The second command prints the public AWS name, such as `ec2-54-81-60-36.compute-1.amazonaws.com`. Paste it in as `<NODEn_PUBLIC_HOSTNAME>`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
TOKEN=$(curl -s -X PUT http://169.254.169.254/latest/api/token \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/local-hostname | xargs
curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/public-hostname | xargs
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
ip-172-31-1-10.ec2.internal
ec2-203-0-113-10.compute-1.amazonaws.com
```

{{% /tab %}}
{{< /tabs >}}

``` yaml
dnsNames: &dnsNames
  - localhost
  - <NODE1_PUBLIC_IP>.nip.io
  - <NODE2_PUBLIC_IP>.nip.io
  - <NODE3_PUBLIC_IP>.nip.io
  - customer1.<NODE1_PUBLIC_IP>.nip.io
  - customer1.tnt.<NODE1_PUBLIC_IP>.nip.io
  - customer1.auth.<NODE1_PUBLIC_IP>.nip.io
  - customer1-tnt-authn.<NODE1_PUBLIC_IP>.nip.io
  - <NODE1_LOCAL_HOSTNAME>
  - <NODE1_PUBLIC_HOSTNAME>
  - <NODE2_LOCAL_HOSTNAME>
  - <NODE2_PUBLIC_HOSTNAME>
  - <NODE3_LOCAL_HOSTNAME>
  - <NODE3_PUBLIC_HOSTNAME>
{{ range split " " $internalIPs }} {{ printf " - %s.%s" . "nip.io" }}
{{ end }}
```

These `customer1` names are for clients that ask the Controller for an OAuth token. Secure App is one. Transaction Diagnostics is the other: its auth plugin calls `/controller/rest/authtoken/v1/token`, and the Controller then calls `customer1-tnt-authn.<dnsDomain>`. The Controller UI, the APM agents, and browser monitoring do not use these names. If you are not installing Secure App or Transaction Diagnostics, leave the `customer1` lines out.

`appdcli start appd` still installs the auth service, and cluster DNS points `customer1.<dnsDomain>`, `customer1.auth.<dnsDomain>`, `customer1-tnt-authn.<dnsDomain>`, and `customer1-tnt-con.<dnsDomain>` at it. That stays inside the cluster. A customer does not add public DNS for these names unless a client outside the cluster opens them. This workshop lists them because later steps install both add-ons, and `nip.io` is how those names resolve here.

{{% notice title="Keep the node 1 nip.io name" style="warning" icon="exclamation-triangle" %}}
Leave `- <NODE1_PUBLIC_IP>.nip.io` in the list. It is the same value as `dnsDomain`. The AIOps ingress only serves names in `dnsNames`, so removing that line makes `https://<NODE1_PUBLIC_IP>.nip.io/pi` fail.
{{% /notice %}}

#### Example from a running environment

Here is the same list filled in from the IP addresses assigned to one running environment. Use your own addresses the same way.

| Node | Public IP | Private IP |
|---|---|---|
| 1 | `54.81.60.36` | `172.31.39.235` |
| 2 | `44.198.181.95` | `172.31.12.161` |
| 3 | `54.166.213.3` | `172.31.45.43` |

Node 1 is the primary node: the one you ran `cluster init` on and are editing these files on. `dnsDomain` and the service URLs below all use its public IP.

The private IPs are what the `range` loop at the bottom of the list turns into `nip.io` names. The AWS names in the list are that environment's `local-hostname` and `public-hostname` values. With those addresses the list is:

``` yaml
dnsNames: &dnsNames
  - localhost
  - 54.81.60.36.nip.io
  - 44.198.181.95.nip.io
  - 54.166.213.3.nip.io
  - customer1.54.81.60.36.nip.io
  - customer1.tnt.54.81.60.36.nip.io
  - customer1.auth.54.81.60.36.nip.io
  - customer1-tnt-authn.54.81.60.36.nip.io
  - ip-172-31-39-235.ec2.internal
  - ec2-54-81-60-36.compute-1.amazonaws.com
  - ip-172-31-12-161.ec2.internal
  - ec2-44-198-181-95.compute-1.amazonaws.com
  - ip-172-31-45-43.ec2.internal
  - ec2-54-166-213-3.compute-1.amazonaws.com
{{ range split " " $internalIPs }} {{ printf " - %s.%s" . "nip.io" }}
{{ end }}
```

`54.81.60.36.nip.io` is that environment's `dnsDomain`.

### Controller/EUM Access Keys

These are the account access keys. They are separate from the license file.

`controllerKey` is the access key for the `customer1` account. Agents send it when they connect to the Controller. The Events service uses the same value. Keep the `&controllerKey` anchor so `controllerInfo.accessKey` stays pointed at it.

`eumKey` is a second access key. EUM uses it when it sends browser and mobile data to the Events service.

Run `uuidgen` twice. Put the first value in `controllerKey` and the second in `eumKey`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
uuidgen
uuidgen
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
a1b2c3d4-e5f6-7890-abcd-ef1234567890
b2c3d4e5-f6a7-8901-bcde-f12345678901
```

{{% /tab %}}
{{< /tabs >}}

``` yaml
  controllerKey: &controllerKey <first uuidgen value>
  eumKey: <second uuidgen value>
```

With the two values from the example output above, the lines are:

``` yaml
  controllerKey: &controllerKey a1b2c3d4-e5f6-7890-abcd-ef1234567890
  eumKey: b2c3d4e5-f6a7-8901-bcde-f12345678901
```

### Service URLs

Point EUM, Events and AIOps at node 1. The stock Events URL uses port `32105`. Change it to the `/events` path.

``` yaml
eum:
  externalUrl: https://<NODE1_PUBLIC_IP>.nip.io
events:
  enableSsl: true
  externalUrl: https://<NODE1_PUBLIC_IP>.nip.io/events
aiops:
  externalUrl: https://<NODE1_PUBLIC_IP>.nip.io/pi
```

With node 1's public IP from the [example environment](#example-from-a-running-environment), `54.81.60.36`, the section is:

``` yaml
eum:
  externalUrl: https://54.81.60.36.nip.io
events:
  enableSsl: true
  externalUrl: https://54.81.60.36.nip.io/events
aiops:
  externalUrl: https://54.81.60.36.nip.io/pi
```

Leave the rest of the file as it is.

Leave everything under `hybrid` as it is. `hybrid.enable` stays `false`. Change that section only when the customer is going to run in hybrid mode. `hybrid.schemaregistry.externalUrl` can keep its `<domain_name>` placeholder.

Leave `enableIngressHttp` at `false`. It is already `false`. Setting it to `true` only publishes port 80 and turns off the HTTPS redirect for EUM, Events, Synthetic, and the schema registry. The rest of the install stays on HTTPS. The ingress certificate is still there. The Controller ingress ignores the flag, so the UI on port 80 still redirects to HTTPS, and the Controller, EUM, and Synthetic responses send HSTS, which makes the browser refuse plain HTTP after that. Inside the cluster, Events, Synthetic, the metric service, and the schema registry still use HTTPS, and the external URLs stay `https://`.

Running the whole platform on HTTP, the way an Enterprise Console Controller can, means editing those chart files. Leave `ingress.defaultCert` at `true` and open the UI with `https://`. The browser warning for the self-signed certificate is expected.
