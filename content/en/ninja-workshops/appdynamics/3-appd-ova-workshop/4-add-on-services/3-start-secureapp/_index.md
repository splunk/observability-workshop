---
title: 3. Start Secure Application
weight: 3
description: Install Cisco Secure Application, turn it on for the customer1 account, give admin its permissions, and set up the vulnerability feed.
draft: false
---

{{% notice title="Work in progress" style="warning" icon="exclamation-triangle" %}}
Everything on this page works up to the vulnerability feed. Automatic feed downloads don't work yet with the shared workshop account: the AppDynamics identity service rejects it with `the credentials provided were invalid`, even though the same account can log in to the download portal in a browser. Until that is fixed, use your own account if it passes the [login check](#check-your-download-portal-login), or the feed file and key your instructor provides.
{{% /notice %}}

Do this on **node 1**, after Automated Transaction Diagnostics is up. Secure Application doesn't depend on Transaction Diagnostics or AIOps, so you can also do this first or in any order. The workshop follows this order only to start one add-on at a time.

Secure Application takes four steps. `appdcli start secureapp` installs the services, but it doesn't turn Secure Application on for the account or give any user permission to use it. Those two steps are manual on every install, not only on Splunk Show. Skip them and the feed setup fails with HTTP 502.

| Step | Where |
|---|---|
| Install the services | Node 1 |
| Turn on Secure Application for `customer1` | Admin console (`admin.jsp`) as `root` |
| Give `admin` the Secure Application permissions | Controller UI as `admin` |
| Set up the vulnerability feed | Node 1 |

## Install the services

The license needs Secure Application units. Check them first:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli secureapp licenseCheck
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
[cisco-controller] ABL Controller License has Secure App Units
ABL License is valid until 2027-01-30 02:59:59
```

{{% /tab %}}
{{< /tabs >}}

The command is still `appdcli start <service> <profile>`. The service is `secureapp` and the profile is `small`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli start secureapp small
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Services started successfully.
```

{{% /tab %}}
{{< /tabs >}}

The pods are in `cisco-secureapp`. Wait until they are `Running`. The `dbm`, `dbpurge`, and `onprem-tenants-syncher` pods are jobs and end as `Completed`.

``` bash
kubectl get pods -n cisco-secureapp
```

`appdcli status application` shows **Cisco Secure Application** as `Failed` until the feed has been processed once. That's expected at this point.

## Turn on Secure Application for the account

Secure Application is turned on per account with the account property `argento.enabled`. Set it in the admin console.

{{% notice title="Use a private window" style="warning" icon="exclamation-triangle" %}}
Open the admin console in an incognito or private browser window. If the browser is already logged in to the Controller as `admin`, `admin.jsp` reuses that session and never shows the `root` login.
{{% /notice %}}

1. In the private window, open `https://<NODE1_PUBLIC_IP>.nip.io/controller/admin.jsp` and log in with the `root` password. That's `appdController.rootPassword` from [secrets.yaml](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/3-install-platform/1-configure-globals/#secretsyaml), `welcome` unless you changed it.
2. Click **Account Settings**.

    ![Admin console home with Account Settings](images/admin-home.png)

3. Select the **customer1** row, then click **Edit**.

    ![Account list with customer1 selected and Edit](images/admin-accounts.png)

4. Next to **Account properties**, click **Add property**. Enter `argento.enabled` as the name and `true` as the value, then click **Save** at the top.

    ![customer1 account with the argento.enabled property](images/admin-account-property.png)

Within a minute, Secure Application picks up the account. Close the private window when you're done.

## Give admin the Secure Application permissions

None of the built-in roles can configure or view Secure Application, not even **Account Owner** or **Administrator**. Create a role with the two account-level Secure Application permissions and give it to `admin`.

1. In a normal browser window, not the private one, log in to the Controller at `https://<NODE1_PUBLIC_IP>.nip.io/controller` as `admin`. Open the **admin** menu at the top right, then **Administration**.

    ![admin menu with Administration](images/controller-admin-menu.png)

2. Select the **Roles** tab and click **Create**.

    ![Roles tab with Create](images/controller-roles.png)

3. On the **General** tab, enter the name `Secure Application Admin`.

    ![New role named Secure Application Admin](images/controller-role-general.png)

4. Select the **Account** tab, click **Add**, and select **Configure Cisco Secure Application** and **View Cisco Secure Application**.

    ![Account tab with the two Secure Application permissions](images/controller-role-account.png)

5. Select the **User and Groups with this Role** tab. Under **Users**, click **Add** and select `admin`. Then click **Save**.

    ![admin assigned to the role, and Save](images/controller-role-users.png)

**Security** now appears in the Controller's left menu. Log out and back in if it doesn't.

## Check the setup

Wait about **5 minutes** after saving the role. Secure Application keeps refusing the new permissions for a few minutes, and restarting its pods doesn't speed that up. Then run the check on node 1:

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli secureapp checkSecureapp
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Account properties are configured for Secure App
...
Permissions are set up for Secure App
...
SecureApp API is responding
Fetching feed status...
OnPrem Feed not processed
Completed Secureapp checks
```

{{% /tab %}}
{{< /tabs >}}

`Account properties are configured` confirms `argento.enabled`. `Permissions are set up` confirms the role. `OnPrem Feed not processed` is expected until the next step.

If it stops at `Check if CONFIG_ARGENTO permission is set for the user`, the role isn't on `admin` yet, or the 5 minutes haven't passed.

{{% notice title="Don't skip this check" style="warning" icon="exclamation-triangle" %}}
Don't set up the feed until `checkSecureapp` shows both `Account properties are configured for Secure App` and `Permissions are set up for Secure App`. If either is missing, the feed commands fail with HTTP 502 and Secure Application stays `Failed`.
{{% /notice %}}

## Set up the vulnerability feed

Secure Application matches the libraries your agents report against a vulnerability feed. There are two ways to load it.

### Check your download portal login

Automatic daily downloads use an AppDynamics download portal account. Check that the account can get a download token before you give it to the appliance. In the workshop, check your own Cisco account first. If it fails, check the shared `workshop@splunko11y.com` account instead. Its password comes from your instructor; see the **Workshop account** note under [Option 1](#option-1-automatic-downloads). Replace `<USERNAME>` and `<PASSWORD>`, and keep the single quotes:

``` bash
curl -s -X POST -H 'Content-Type: application/json' \
  https://identity-api.appdynamics.com/v3.0/oauth/token \
  -d '{"username":"<USERNAME>","password":"<PASSWORD>","scopes":["download"]}'
history -c && history -w
```

A response that starts with `{"access_token":"` means the account works. `{"error":"the credentials provided were invalid."}` means the appliance won't be able to download the feed with it. Use the feed file instead.

### Option 1: automatic downloads

{{% notice title="Workshop account" style="info" icon="info-circle" %}}
In the workshop, try your own Cisco account first. If it fails the login check, use the shared `workshop@splunko11y.com` download portal account instead. Your instructor gives you its password. Splunk employees can also find it on the internal [Setup for AppDynamics Workshop](https://splunk.atlassian.net/wiki/spaces/O11YS/pages/1080803164189/Setup+for+AppDynamics+Workshop) page. On a customer install, use the customer's own download portal account.
{{% /notice %}}

If the login check passed, store the account. The command asks for the password.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli secureapp setDownloadPortalCredentials <USERNAME>
appdcli secureapp restartFeedProcessing
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Enter Portal Password:
Setting Download Portal username and password
Signing into controller as admin for customer1 at <NODE1_PUBLIC_IP>.nip.io
Authenticated admin for account customer1
{"portalUser":"<USERNAME>"}
Download Portal username and password are set
deployment.apps/ats restarted
```

{{% /tab %}}
{{< /tabs >}}

`Download Portal username and password are set` only means the appliance stored them. It doesn't check them with the portal. If they're rejected, the `ats` pod logs `unable to provision auth token for the portal download`.

### Option 2: feed file and key

Your instructor provides a feed file (`secapp_data_<version>.dat`) and its feed key. Copy both to node 1, then:

``` bash
appdcli secureapp setFeedKey <path to feed key>
appdcli secureapp uploadFeed <path to feed file>
appdcli secureapp restartFeedProcessing
```

`uploadFeed` fails with `no air-gap key stored in database` until the key is set.

### Confirm the feed

Feed processing takes a few minutes after `restartFeedProcessing`.

{{< tabs >}}
{{% tab title="Command" %}}

``` bash
appdcli secureapp feedStatus
appdcli secureapp health
appdcli status application
```

{{% /tab %}}
{{% tab title="Example Output" %}}

``` text
Feed Entries: <count>
Secureapp checks have passed
| Cisco Secure Application                | Success       |
```

{{% /tab %}}
{{< /tabs >}}

Until a feed is processed, `health` ends with `feed has not been processed on at least one vuln pod`, and the status row stays `Failed`. If it stays that way, check the `ats` pod's log as described in [Secure Application Feed Not Processed](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/8-troubleshooting/4-secure-app-feed/).

{{% notice title="Command form" style="info" icon="info-circle" %}}
Older documentation uses `appdcli run secureapp <option>`. It still works but prints a deprecation warning. Use `appdcli secureapp <option>`.
{{% /notice %}}
