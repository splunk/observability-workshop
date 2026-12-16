---
title: 6. トラック1 - カバレッジディテクター
weight: 6
---

## カバレッジを独立したディテクターにすべき理由

Splunkの **Heartbeat Check** は、「このMTSはレポートし続けるはずである」ことを表す組み込みの条件で、すべてのエンティティがメトリクスを送信していることを確認するのに役立ちます。

このモジュールでは、**母集団が100%であることを確認済み** のシグナルにこれを設定します。**カバレッジディテクター** は、ほぼ100%であると期待されるメトリクス（例: `container.cpu.usage` や `k8s.container.ready`）に設定すべきものだからです。

{{% notice title="注意" style="info" %}}
**一部のPodがまったく送信しない** メトリクスに **Heartbeat** を設定すると、沈黙しているPod群について永遠に発報し続けます。このモジュールでは、母集団がすでに50%であるため、カバレッジチェックとして `service.request` にHeartbeatを設定しません。
{{% /notice %}}

> [!NOTE]
レポートしているエンティティからテレメトリが欠落するのは別の障害モードであり、このワークショップでは扱いません。

### コンテナCPUにHeartbeatを作成する

{{% notice title="演習" style="green" icon="running" %}}

1. クリップボードで **`container.cpu.usage`** を選択したままにします（checkout Podのフィルターは適用したままです）。**Create detector** を選択します。
![metric-explorer](../images/06-clipboard-create.webp)
2. New Alert Ruleウィザードが読み込まれます。**Alert signal** で、メトリクスが `container.cpu.usage` であること、フィルターに `sf_environment` / `astronomy-shop-*` とcheckout（`service.name`）が含まれていることを確認します。
![metric-explorer](../images/06-clipboard-signal.webp)
3. **Alert condition** で `Heartbeat Check` を選択します。
![metric-explorer](../images/06-clipboard-cond.webp)
4. **Alert settings** で、**Hasn’t reported for** を `15 minutes` に設定します。チャートをプレビューします。
![metric-explorer](../images/06-clipboard-sett.webp)
5. **Alert message** で、重大度を `Minor` にします。メッセージ本文に **Explorer URL**（モジュール5で取得したもの）を貼り付けます。
6. オプションで、ヒントとして `Mute pods: confirm k8s.container.ready and service.request population before treating this as an app outage.` を追加します。'Done Editing' をクリックして続行します。
![metric-explorer](../images/06-clipboard-msg.webp)
7. **Recipients**: スキップするか、ファシリテーターから提供されたワークショップのチャンネルを追加します。
8. ルール名を `checkout-coverage-cpu-heartbeat-15m` にして、'Activate..' をクリックします
![metric-explorer](../images/06-clipboard-nm.webp)
9. 次に、アラートのノイズを減らすためにディテクターを **Mute** します。**ファシリテーターから指示があった場合のみ** 有効化してください。
![metric-explorer](../images/06-clipboard-mute.webp)

{{% /notice %}}

### 重大度ごとに複製し、Readyシグナルを追加する

次に、別の重大度用に2つ目のディテクターを作成しましょう。

{{% notice title="演習" style="green" icon="running" %}}

1. ディテクターの **Alert Rules** タブで、15分のルールを **Clone** します。
![metric-explorer](../images/06-clipboard-clone.webp)
2. 'Edit' をクリックし、'Hasn't reported for' を `30 minutes`、'Severity' を `Major`、名前を `checkout-coverage-cpu-heartbeat-30m` に設定します。
![metric-explorer](../images/06-clipboard-30m.webp)
2. もう一度複製し、'Hasn't reported for' を `60 minutes`、'Severity' を `Critical`、名前を `checkout-coverage-cpu-heartbeat-60m` に設定します。
![metric-explorer](../images/06-clipboard-all.webp)
3. 時間が残っていればオプションで、クリップボードのメトリクス **`k8s.container.ready`** から再度 **Create detector** を実行し、HeartbeatまたはReadyが0のときのしきい値を設定します。名前は `checkout-coverage-container-ready` にします。

{{% /notice %}}

#### 理解度チェック

`container.cpu.usage` のHeartbeatがカバレッジディテクターになり、`service.request` のしきい値がそうならないのはなぜでしょうか？

{{< details summary="ここをクリックして回答を表示" >}}
`service.request` は沈黙しているPodでは欠落しているため、これに対するレイテンシー/エラーのディテクターは、しきい値を超えるメトリクス系列が存在しないので **沈黙しているPodについては決して発報しません**。そのため、専用のカバレッジディテクターが必要です。

一方、`container.cpu.usage` は、選択したすべてのPodに存在する、エクスポートされたコンテナCPUシグナルです。
{{< /details >}}

### 学んだこと

- 沈黙しているPodには、母集団カバレッジが50%の `service.request` に対するレイテンシールールではなく、`container.cpu.usage` のようにカバレッジ100%のメトリクスに対するHeartbeatが必要な理由。
- 15 / 30 / 60分のルールなどの複製を使って、Minor / Major / Criticalなどの異なる重大度に対応付ける方法。
- アラートメッセージにExplorer URLのコンテキストを追加して、チームがメトリクスの可用性や母集団カバレッジを検証できるようにする方法。
