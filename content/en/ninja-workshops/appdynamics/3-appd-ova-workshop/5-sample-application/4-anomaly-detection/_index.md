---
title: 4. Turn On Anomaly Detection
weight: 4
description: Turn on Anomaly Detection for ShopEasy so its machine learning models start training.
draft: false
---

Anomaly Detection learns what normal looks like for each business transaction and server, then reports when one of them behaves differently. It's turned on per application, and turning it on also turns on Automated Root Cause Analysis. AIOps is already installed from [Start AIOps](/en/ninja-workshops/appdynamics/3-appd-ova-workshop/4-add-on-services/1-start-aiops/), so this is only the switch in the Controller.

Turn it on as soon as ShopEasy is reporting. The models need **24 to 48 hours** of traffic before Anomaly Detection reports anything.

## Turn it on

1. In the Controller, select **Alert & Respond** in the left menu, then **Anomaly Detection**.
2. Click **Select...** at the top, then **Applications > ShopEasy**.

    ![Selecting ShopEasy on the Anomaly Detection page](images/ad-select-app.png)

3. Set the switch to **ON**. The sensitivity shows **Medium**, the default.

You can also get there from inside the application. Open **Applications > ShopEasy**, or the browser app under **User Experience**, select **Alert & Respond** in the application's left menu, then **Anomaly Detection**. The page opens with that application already selected.

![Alert & Respond opened from inside ShopEasy](images/ad-from-app.png)

## Watch the models train

The **Model Training** tab lists every business transaction and server ShopEasy reports, with its training status.

![Model Training tab for ShopEasy](images/ad-model-training.png)

| Status | Meaning |
|---|---|
| In Training | The model is still learning this entity's normal behavior |
| Ready | Training is complete and the entity is healthy |
| Warning or Critical | Training is complete, and the entity had anomalies of that severity during training |
| Not Available | Anomaly Detection can't see the entity yet, or it has too little traffic for a reliable model |

While the models train, rows show **In Training**. A few ShopEasy rows stay **Not Available** even after training, such as `/` and `/error` on the backend tiers. They get very few calls per minute, and no model is trained for transactions with very low traffic.

Once rows are **Ready**, anomalies appear on the **Anomalies** tab, and on the business transactions they affect.

## Sensitivity and test mode

**Configure Anomaly Detection** on the right opens the optional settings.

![Configure Anomaly Detection dialog](images/ad-configure.png)

| Setting | What it changes |
|---|---|
| Detection Sensitivity | How unusual behavior has to be before it's reported. **High** reports more anomalies with lower statistical confidence. **Low** reports fewer with higher confidence. **Medium** is the default |
| Test mode | Tunes the models for non-production environments with low traffic, so anomalies are still detected when there are few calls |

Neither setting shortens training. Sensitivity only changes how many anomalies are reported after the models are ready. Leave both at their defaults for ShopEasy; eight shoppers produce enough traffic for the regular models.

{{% notice title="Browser app" style="info" icon="info-circle" %}}
Anomaly Detection for the browser app is a separate switch. To turn it on for `ShopEasy-Web`, choose **User Experience: Browser Apps > ShopEasy-Web** in the same **Select...** menu, or open the browser app and select **Alert & Respond > Anomaly Detection** in its left menu. Then set it to **ON**.
{{% /notice %}}
