---
title: 1.5 Splunk Observability Cloudでの検証
linkTitle: 1.5 クラウドでの検証
weight: 5
time: 3 minutes
---

この任意の手順では、セットアップ時に設定したSplunk Observability Cloudの組織に、トレースとメトリクスのエクスポーターが到達できることを確認します。

{{% notice title="この手順をスキップする場合" style="warning" %}}
セットアップでクラウドへのエクスポートを有効にしなかった場合は、この手順をスキップします。ステップ1.2から1.4までのローカルでの検証で十分です。
{{% /notice %}}

{{% exercise title="ワークショップのトレースとホストメトリクスを見つける" %}}

この検証に使うテレメトリは、ステップ1.2と1.3ですでに生成されています。クラウドへのエクスポートが有効な場合、Collectorはホストメトリクスを継続的に送信し、ステップ1.3で生成した `/movie-validator` スパンも送信します。`loadgen` を再度実行する必要はありません。ステップ1.4で生成したワークショップのログはローカルで検証するもので、このクラウドでの確認の対象ではありません。

1. **Command terminal** で、クラウドモードが有効になっていることを確認します。

   ```bash
   source ../workshop-env.sh
   echo "${CONF2026_CLOUD_ENABLED}"
   ```

   値が `true` で、かつCollectorが実行中の場合にのみ先に進みます。

2. Collectorが検出した正確なホスト名を表示します。

   ```bash
   jq -r '
     .resourceMetrics[].resource.attributes[]
     | select(.key == "host.name")
     | .value.stringValue
   ' agent-metrics.out | sort -u
   ```

   表示されたホスト名をコピーします。検出されたホスト名は、ターミナルのプロンプトに表示される名前と異なる場合があります。

3. Splunk Observability Cloudのナビゲーションメニューで、**Infrastructure** を選択します。**Active hosts** ナビゲーターを検索して選択します。

   ![Infrastructure Overview showing Active hosts in the navigator search results](../../images/cloud-validation-active-hosts-navigator.webp)

4. 検出されたホスト名を検索フィールドに貼り付けます。結果の中から、そのホストと完全に一致するものを見つけます。

   ![Active hosts navigator filtered to show the detected workshop host](../../images/cloud-validation-host-search.webp)

5. 一致するホスト名を選択します。ホストナビゲーターに、直近のCPU、メモリ、ディスク、負荷、またはネットワークのメトリクスが表示されることを確認します。

   ![Host navigator showing infrastructure metrics for the selected workshop host](../../images/cloud-validation-host-navigator.webp)

6. Splunk Observability Cloudで **APM > Traces**（Trace Analyzer）を選択し、直近15分間などの最近の時間範囲を選んで、**All traces** を選択します。サービス `cinema-service` とオペレーション `/movie-validator` でフィルタリングします。

   ![Trace Analyzer filtered to cinema-service and movie-validator with matching traces listed](../../images/cloud-validation-trace-analyzer.webp)

7. 表示されたトレースを開き、`/movie-validator` スパンを選択します。**Span properties** で、属性にサンプルの `user.*` フィールドと `otelcol.service.mode=agent` が含まれていることを確認します。

   ![Trace view with the movie-validator span selected and its attributes displayed in Span properties](../../images/cloud-validation-trace-span-properties.webp)

テレメトリが検索できるようになるまで、数分かかることがあります。何も表示されない場合は、まずトレースとワークショップのCPUメトリクスがローカルに存在することを確認します。次に、**Collector terminal** で `401`、DNS、TLS、またはエクスポートのエラーが出ていないかを調べ、`workshop-env.sh` のレルム、エンドポイント、アクセストークンのインジェスト権限を再確認します。

トレースとホストメトリクスの両方が表示されれば、CollectorはSplunk Observability Cloudに正常にデータを送信しています。

{{% /exercise %}}
