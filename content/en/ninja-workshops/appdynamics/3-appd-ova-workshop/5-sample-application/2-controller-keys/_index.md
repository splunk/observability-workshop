---
title: 2. Connect It to the Controller
weight: 2
description: Copy the account access key and a browser app key from the Controller into config/shopeasy.env.
draft: false
---

ShopEasy needs two keys from the Controller. The Java agents use the **access key** to report to the `customer1` account. The browser agent in the store's pages uses the **app key** of a browser application.

Log in to the Controller at `https://<NODE1_PUBLIC_IP>.nip.io/controller` as `admin` / `welcome`. For the example environment that's `https://54.81.60.36.nip.io/controller`.

## Copy the access key

1. Click **admin** in the top right corner, then **License**.

    ![Admin menu with License](images/admin-menu-license.png)

2. Select **Account** on the left.
3. Next to **Access Key**, click **Show** and copy the key.

    ![License Account page](images/license-account.png)

## Create the browser app

1. Select **User Experience** in the left menu. The **Browser Apps** tab opens. If a **What's new in Browser Monitoring?** window appears, click **OK**.
2. Click **Add App**. On a new Controller with no browser apps yet, the button says **Create Browser App** instead.
3. Choose **Create an Application manually**, enter `ShopEasy-Web`, and click **OK**.

    ![Create application dialog](images/browser-apps-add.png)

    The Controller opens the new app's dashboard. Until ShopEasy sends browser data, the dashboard shows red pop-ups such as `ADQL query failed` or `Invalid application id`. They're expected; close them.

4. Go back to **User Experience** in the left menu. On **Browser Apps**, the app key is next to `ShopEasy-Web`. Copy it.

    ![Browser Apps list with the app key](images/browser-apps-list.png)

## Write the config file

On the utility server, go to the ShopEasy folder, copy the example config, and lock it down. It holds the access key, so only `splunk` can read it.

``` bash
cd ~/observability-workshop/workshop/appd-ova/shopeasy
cp config/shopeasy.env.example config/shopeasy.env
chmod 600 config/shopeasy.env
vi config/shopeasy.env
```

Set these values. Use node 1's **public** IP: the agents and the shoppers' browsers both reach the Controller and the EUM collector through that `nip.io` name on port 443.

| Setting | Value |
|---|---|
| `APPD_CONTROLLER_HOST` | `<NODE1_PUBLIC_IP>.nip.io` |
| `APPD_ACCESS_KEY` | The access key you copied |
| `SHOPEASY_EUM_APP_KEY` | The `ShopEasy-Web` app key you copied |
| `SHOPEASY_EUM_BEACON_URL` | `https://<NODE1_PUBLIC_IP>.nip.io` |

Leave the rest as they are. For the example environment, the changed lines are:

``` bash
APPD_CONTROLLER_HOST=54.81.60.36.nip.io
APPD_ACCESS_KEY=<ACCESS_KEY>
SHOPEASY_EUM_APP_KEY=<EUM_APP_KEY>
SHOPEASY_EUM_BEACON_URL=https://54.81.60.36.nip.io
```

`APPD_APP_NAME=ShopEasy` is the APM application the agents create on their first connection. You don't create it in the UI.
