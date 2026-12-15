---
title: ワークショップセットアップ
weight: 99
linkTitle: ワークショップセットアップ
hidden: true
---

## **Observability ワークショップ セットアップガイドへようこそ**

このガイドでは、Splunk Observability Cloudでワークショップ環境をセットアップするために必要な手順を説明します。事前構成済みの組織を使う場合も、トライアルをセットアップする場合も、このガイドで対応できます。

### **Splunk4Rookies - Observability Cloud ワークショップ プレゼンテーション**

公式のワークショップ プレゼンテーションは [**Cisco Sharepoint**](https://cisco.sharepoint.com/:p:/s/spk_splunkshowcontentrepo/EVOz38iE_mVU5ejCZMOkQE8BN9YSp5VvabMLhPTGUWddpg) で入手できます。ワークショップ参加者を案内する際にご活用ください。

### **提供されている組織（Splunk 社員限定）**

Splunk社員の方は、以下の事前構成済み組織を使ってObservabilityワークショップを実施できます。これらの組織では、提供中のすべてのワークショップに必要な機能が有効になっています。

- **利用可能なワークショップ組織**
  - **[CoE Workshop EMEA (EU0)](https://app.eu0.signalfx.com/#/home/EsGF1sXAEAA)**
  - **[Observability Workshop EMEA (EU0)](https://app.eu0.signalfx.com/#/home/EaJHc4vAEAA)**
  - **[Observability Workshop AMER (US1)](https://app.us1.signalfx.com/#/home/EPNXccRAwAA)**
  - **[APAC-O11y-Workshop (US1)](https://app.us1.signalfx.com/#/home/FA-6LDcA4AA)**

### **ブロックされている組織**

以下の組織は**ブロック**されており、ワークショップの実施には使用できません。

- **EU Splunk Show (EU0)**
- **US Splunk Show (US1)**
- **Show Playground (US1)**

### **トライアル組織**

事前構成済みの組織を使わない場合は、任意の**トライアル組織**にワークショップ環境を作成できます。デフォルトのトライアルでは、1か月あたり以下のリソースが提供されます。

- 25ホスト
- 25 APMホスト
- 25 x 10k RUMセッション

### **トライアル組織の制限事項**

以下の機能はトライアル組織ではデフォルトで**利用できない**ため、有効化が必要です。

- **Synthetic Monitoring**

### **Splunk Cloud/Enterprise の要件**

Splunk Observability Cloudにログを送信するには、**Splunk Cloud** または **Splunk Enterprise** 環境へのアクセスが必要です。以下を確認してください。

- Splunk環境に **splunk4rookies-workshop** という名前のインデックスが存在すること。  
- Log Observer Connectが構成されていること。**Splunk Enterprise** または **Splunk Cloud Platform** を使用している場合は、[**Log Observer Connect のセットアップ手順**](https://help.splunk.com/en/splunk-observability-cloud/manage-data/view-splunk-platform-logs/introduction-to-splunk-log-observer-connect)に従ってください。

### **トライアル組織の構成**

新しいトライアル組織では、[**Trial Org Configuration**](/workshop-setup/4-org-configuration/) セクションに記載されている手順も完了する必要があります。
