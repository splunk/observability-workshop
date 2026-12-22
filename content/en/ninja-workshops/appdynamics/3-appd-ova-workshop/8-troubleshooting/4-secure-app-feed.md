---
title: Secure Application Feed Not Processed
linkTitle: Secure Application Feed
weight: 4
description: Check the ats and vuln pods when Secure Application stays Failed or the feed setup returns HTTP 502.
draft: false
---

Secure Application stays `Failed` in `appdcli status application` until it has processed a vulnerability feed once. Two pods in `cisco-secureapp` handle the feed:

| Pod | What it does |
|---|---|
| `ats` | Downloads the feed from the AppDynamics download portal, or loads the feed file you uploaded |
| `vuln` | Reads the feed and matches it against the libraries your agents report |

When the feed doesn't load, the `ats` log says why.

## Feed setup returns HTTP 502

**What you see:** `appdcli secureapp setDownloadPortalCredentials` fails with HTTP 502, or `appdcli secureapp checkSecureapp` stops at `Check if CONFIG_ARGENTO permission is set for the user`.

**Why:** Secure Application isn't turned on for `customer1`, or `admin` doesn't have the Secure Application permissions yet. Nothing about the feed has been tried.

**Fix:** Go back to [Start Secure Application](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/4-add-on-services/3-start-secureapp/). Check that the `argento.enabled` property is on `customer1` and that the **Secure Application Admin** role is on `admin`. Wait about 5 minutes after saving the role, then run `checkSecureapp` again.

## Feed not processed

**What you see:** `appdcli secureapp feedStatus` keeps showing `OnPrem Feed not processed`, and `health` ends with `feed has not been processed on at least one vuln pod`.

First check the pods. `ats` should be `Running` with few or no restarts. `vuln` restarting several times is normal before the first feed.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
kubectl get pods -n cisco-secureapp | grep -E '^(NAME|ats|vuln)'
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
NAME                                                READY   STATUS      RESTARTS         AGE
ats-569ccd8b89-2fcs2                                1/1     Running     0                103m
vuln-6db6b68df-sxvcw                                1/1     Running     11 (8m54s ago)   133m
```

{{% /tab %}}
{{< /tabs >}}

Then summarize the `ats` log for the last 30 minutes. The log is JSON, so the command pulls out just the message text and counts each one:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
kubectl logs -n cisco-secureapp deploy/ats --since=30m | grep -iE 'portal|feed|download' | grep -o '"body":"[^"]*"' | sort | uniq -c
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
      6 "body":"attempting on-prem auto download"
      6 "body":"on-prem air-gap feed license key ciphertext strangely empty, skipping air-gap feed processing task"
      6 "body":"unable to provision auth token for the portal download, trying again ..."
```

{{% /tab %}}
{{< /tabs >}}

`ats` tries again about every 5 minutes. Match the messages to this table:

| Message | What it means | Fix |
|---|---|---|
| `unable to provision auth token for the portal download` | The download portal rejected the username and password (HTTP 400) | Run the [login check](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/4-add-on-services/3-start-secureapp/#check-your-download-portal-login). If it returns `the credentials provided were invalid.`, use the feed file instead |
| `air-gap feed license key ciphertext strangely empty` | No feed key is set, so `ats` skips the feed file path | Expected with automatic downloads. With a feed file, run `appdcli secureapp setFeedKey` first |
| `attempting on-prem auto download` with no error after it | The download is running | Wait a few minutes, then run `appdcli secureapp feedStatus` |

`appdcli secureapp setDownloadPortalCredentials` printing `Download Portal username and password are set` doesn't mean the portal accepted them. It only means the appliance stored them. The `ats` log is where a rejected login shows up.

## vuln pod keeps restarting

**What you see:** the `vuln` pod's restart count keeps going up.

**Why:** Until a feed is processed, `vuln` waits for the feed, gives up, and restarts. Its log repeats `on-prem feed not available, retrying later`:

``` bash
kubectl logs -n cisco-secureapp deploy/vuln --tail=200 | grep -o '"body":"[^"]*"' | sort | uniq -c | sort -rn | head
```

**Fix:** Fix the feed using the `ats` messages above. The restarts stop once a feed is processed.
