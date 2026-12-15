---
title: Splunk Agent Observabilityにサインイン
linkTitle: 2. Splunk Agent Observabilityにサインイン
weight: 2
time: 5 minutes
---

## Splunk Agent Observabilityにサインイン

Splunk Agent Observabilityにアクセスするには、ブラウザで[https://console.multitenant.sao.splunkcloud.com`](https://console.multitenant.sao.splunkcloud.com)に移動します。

資格情報は、EC2インスタンスの環境変数に保存されています。

```bash
echo $SPLUNK_AO_USER
echo $SPLUNK_AO_PASSWORD
```

この資格情報を使用してSplunk Agent Observabilityにサインインします。

サインイン後、`workshop` orgが選択されていることを確認してください。次のような画面が表示されます。

![Splunk Agent Observability Initial Screen](../../images/splunkagentobservability.webp)
