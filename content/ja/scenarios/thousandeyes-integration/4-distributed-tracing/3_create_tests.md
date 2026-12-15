---
title: テストの作成
linkTitle: 4.3 テストの作成
weight: 1
time: 10 minutes
description: テストの作成
---

## 概要

ここでは、このインテグレーションを実証するためのテストを作成します。

3つのテストを作成します。

* ThousandEyesエージェント（クラスター内部）からのテスト。アプリケーションがパブリックインターネットからアクセスできない場合に有用です
* より興味深いトレース（クラスター内部）
* パブリックインターネットからのテスト。パブリックURLとThousandEyes Cloud Agentを使用します

### ステップ 1: HTTP テスト（Kubernetes クラスター内）

1. ThousandEyesで、**Network & App Synthetics > Test Settings** に移動します。
2. **Add New Test** をクリックし、**HTTP Server** を選択します。
3. テストを設定します。

    * **URL**: `http://api-gateway.default.svc.cluster.local:82/`
    * **Test Name**: `[Name] Frontend Available (In Cluster)`
    * **How often test runs**: 10 minutes
    * **Agents**: `Enterprise Agents` タブを選択し、このガイドの前のステップでデプロイしたエージェントを選択します
    * **Enable distributed tracing**: 有効にします
    * **Verify Content**: オプションです。返されるページコンテンツを検証したい場合は `PetClinic` を使用します。

    ![ThousandEyes Script Settings](../../images/test-distributed-tracing.png?width=20vw)

4. **Instant Test** をクリックします

    {{% notice title="Instant Test" style="info" %}}
    これにより新しいタブが開き、テストは保存されませんのでご注意ください。
    {{% /notice %}}

5. **Service Map** タブに切り替えます

ThousandEyesでサービスマップビューが表示されるまで少し時間がかかる場合がありますが、Splunk Observability Cloudでトレースを確認できるはずです。

1. トレースをコピーします
2. Splunk Observability Cloudで、**APM > Trace Analyzer** に移動し、トレースを貼り付けて **Go** をクリックします

最終的に、以下のような表示が確認できるはずです。

![Test 1 - ThousandEyes](../../images/test1-te.png?width=35vw)

![Test 1 - APM](../../images/test1-apm.png?width=35vw)

### ステップ 2: HTTP テスト（Kubernetes クラスター内）- より興味深いトレース

ステップ1を繰り返しますが、URLには `http://api-gateway.default.svc.cluster.local:82/api/customer/owners`（Owners List）を使用します。

同じテストを編集して、Instant Testを実行できます。

より興味深いマップが得られるはずです。
![Test 2 - ThousandEyes](../../images/test2-te.png?width=35vw)

![Test 2 - APM](../../images/test2-apm.png?width=35vw)

{{% notice title="ThousandEyesの失敗" style="note" %}}
ThousandEyesでテストが失敗していることに気づきましたか？これは、Owners Listに基づいて **Verify Content** を変更しなかったためです。
![Test 2 - ThousandEyes Verify Content Failure](../../images/test2-te-fail.png?width=20vw)
{{% /notice %}}
