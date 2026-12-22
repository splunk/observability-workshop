---
title: SSH Session Times Out
linkTitle: SSH Session Times Out
weight: 3
description: Stop the 15-minute shell logout by commenting out TMOUT.
draft: false
---

The SSH window closes after 15 minutes of sitting at the prompt.

`/etc/bash.bashrc` sets `TMOUT=900` and marks it readonly. Bash then logs that shell out after 15 minutes with no typing. The timer runs only while the shell is waiting at the prompt. A command that is still running, including `appdcli start appd small`, does not start it. `unset TMOUT` fails in a shell that already loaded the line.

`ClientAliveInterval 300` in `sshd_config` is an SSH keepalive. It is not this logout.

On each node, comment out the `TMOUT` line. `sudo` asks for your `appduser` password.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
sudo sed -i '/TMOUT=900/s/^/# /' /etc/bash.bashrc
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
[sudo] password for appduser:
```

{{% /tab %}}
{{< /tabs >}}

Log off and SSH back in. The session you already have still has the readonly timer. A new login should show the variable unset:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
echo "${TMOUT-unset}"
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
unset
```

{{% /tab %}}
{{< /tabs >}}

Do this on all three nodes if you keep a session open on each one. Run the `sed` once. A second run comments the line again.

The utility server has the same timer, so the **Web SSH** terminal closes too, and any node sessions opened from it end with it. Run the same `sed` there as `splunk`. `sudo` doesn't ask for a password on the utility server. Then reload the Web SSH page and log in again.

ShopEasy keeps running when a session closes. Its services and shoppers run in the background.
