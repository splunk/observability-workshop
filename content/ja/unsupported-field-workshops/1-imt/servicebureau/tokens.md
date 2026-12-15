---
title: 使用量の制御
linkTitle: 6.2 使用量の制御
weight: 2
---

* 個別のAccess Tokenを作成して上限を設定することで、使用量を制限する方法を学びます。

## 1. Access Token

Hosts、Containers、Custom Metrics、High Resolution Metricsの消費量を制御したい場合は、複数のAccess Tokenを作成し、組織内のさまざまな部門に割り当てることができます。

UIで左下の **>>** をクリックし、**General Settings** の下にある **Settings → Access Tokens** を選択します。

**Access Tokens** インターフェースには、生成済みのAccess Tokenの一覧として、割り当て量の概要が表示されます。どの組織にも、最初のセットアップ時に **Default** トークンが生成されますが、通常は複数のトークンが設定されています。

各トークンは一意で、消費できるHosts、Containers、Custom Metrics、High Resolution Metricsの数に上限を設定できます。

**Usage Status** 列を見ると、トークンが割り当てられた上限を超えているかどうかをすぐに確認できます。

![New token](../../images/access-tokens.png)

## 2. 新しいトークンの作成

{{% button style="blue" %}}New Token{{% /button %}} ボタンをクリックして、新しいトークンを作成しましょう。**Name Your Access Token** ダイアログが表示されます。

新しいトークンの名前を自分のイニシャルを使って入力し（例: RWC-Token）、**Ingest Token** と **API Token** の両方のチェックボックスに必ずチェックを入れてください！

![Name Your token](../../images/new-access-token.png)

{{% button style="blue" %}}OK{{% /button %}} を押すと、**Access Token** UIに戻ります。他の参加者が作成したトークンと並んで、新しいトークンが表示されているはずです。

![full tokenlist](../../images/access-token-created.png)

名前を間違えた場合や、トークンを無効化/有効化したい場合、トークンの上限を設定したい場合は、トークンの上限の後ろにある省略記号（**...**）メニューボタンをクリックして、トークンの管理メニューを開きます。

![Show Menu](../../images/manage-access-token.png)

入力ミスをした場合は、**Rename Token** オプションを使用してトークンの名前を修正できます。

## 3. トークンの無効化

トークンを使ってメトリクスを送信できないようにする必要がある場合は、トークンを無効化できます。

**Disable** をクリックすると、トークンが無効化されます。無効化されたトークンは、Splunk Observability Cloudへのデータ送信に使用できなくなります。

以下のスクリーンショットのように、トークンの行がグレー表示になり、無効化されたことを示します。

![Token disabled](../../images/disable-access-token.png)

省略記号（**...**）メニューボタンをクリックして、トークンを無効化してから有効化してみてください。

## 4. トークンの使用量上限の管理

次に、**...** メニューのManage Token Limitをクリックして、使用量の制限を始めましょう。

Manage Token Limitダイアログが表示されます。

![Set Limits on token](../../images/manage-token-limit.png)

このダイアログでは、カテゴリごとに上限を設定できます。

各使用量メトリクスに、以下のとおり上限を指定してください。

| 上限 | 値 |
| ----- | ----- |
| Host Limit | 5 |
| Container Limit | 15 |
| Custom Metric Limit | 20 |
| High Resolution Metric Limit | 0 |

このラボでは自分のメールアドレスを使用し、ダイアログボックスの数値が上の表のとおりになっていることを再確認してください。

トークンの上限は、使用量が5分間にわたって上限の90%を超えたときに、1人以上の受信者に通知するアラートのトリガーとして使用されます。

受信者を指定するには、{{% button style="blue" %}}Add Recipient{{% /button %}} をクリックし、使用する受信者または通知方法を選択します（受信者の指定は任意ですが、強く推奨します）。

トークンのアラートの重要度は常にCriticalです。

{{% button style="blue" %}}Update{{% /button %}} をクリックして、Access Tokenの上限とアラートの設定を保存します。

{{% notice title="Note: トークンの上限を超えた場合" style="info" %}}
ある使用量カテゴリでトークンが上限に達するか上限を超えると、そのカテゴリの新しいメトリクスはObservability Cloudで保存・処理されなくなります。これにより、チームが無制限にデータを送信して予期しないコストが発生することを防げます。
{{% /notice %}}

{{% notice title="Note: 高度なアラート" style="info" %}}
90%に達する前にアラートを受け取りたい場合は、任意の値を使用して追加のディテクターを作成できます。これらのディテクターの通知先を特定のAccess Tokenを消費しているチームにすれば、管理者が対応する必要が生じる前にチーム自身で対処できます。
{{% /notice %}}

実際の企業では、これらの新しいAccess Tokenをさまざまなチームに配布し、各チームがObservability Cloudに送信できる情報やデータの量を制御します。

これにより、Observability Cloudの割り当て量の消費を細かく調整し、超過を防ぐことができます。

**おめでとうございます！** これでService Bureauモジュールは完了です。
