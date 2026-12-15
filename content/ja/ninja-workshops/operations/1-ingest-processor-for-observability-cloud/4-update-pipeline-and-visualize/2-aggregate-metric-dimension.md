---
title: 高カーディナリティのディメンションの集約と削除
linkTitle: 4.2 高カーディナリティのディメンションの集約と削除
weight: 3
---

パイプラインにディメンションを追加したので、メトリクスをチャート化して、これらのディメンションをグループ化やフィルタリングにどのように使用できるかを確認します。次に、Metrics Pipeline Managementを使用してメトリクスを集約し、ノイズの多い `auditID` ディメンションを削除します。これにより、Ingest Processor Pipelineに一切変更を加えずにカーディナリティを削減できます。

{{% exercise title="新しいディメンションの確認" %}}

**1.** 前のセクションで作成したチャートを閉じた場合は、右上隅の **+** アイコン → **Chart** をクリックして、新しいチャートを作成します。

![Create New Chart](../../images/create_new_chart.png?width=40vw)

**2.** 新しく作成したチャートの **Plot Editor** で、メトリクス名フィールドに **Ingest Processor Pipeline** で作成したメトリクスの名前（`k8s_audit_UNIQUE_FIELD`）を入力します。

**3.** メトリクスが1つから多数に変化していることに注目してください。これは、パイプラインを更新してディメンションを含めたときに起きた変化です。`auditID` ディメンションはKubernetes Auditイベントごとに一意であるため、すべてのメトリクスデータポイントがそれぞれ独自のMTSを作成するようになりました。これはカーディナリティの爆発です。メトリクスは技術的にはより詳細になりますが、一度しか使われないこれらの時系列は、実際にチャート化やアラートに使える価値を何も生まないまま、使用量を膨らませます。

![Metric Timeseries](../../images/metric_timeseries.png?width=40vw)

{{% notice title="注意" style="info" icon="info" %}}
これは実際の環境でよくある状況です。チームが便利な識別子をディメンションとして追加すると、MTS数が想定をはるかに上回る速さで増加します。次の演習では、Metrics Pipeline Managementを使用してこのカーディナリティを再び制御下に置きます。すべてSplunk Observability CloudのUIから行い、Ingest Processor Pipelineやデータを送信しているシステムには手を加えません。
{{% /notice %}}

{{% /exercise %}}

{{% exercise title="auditIDディメンションの集約と削除" %}}

ここでは、**Metrics Pipeline Management** を使用して集約ルールを作成し、メトリクスを、一意の `auditID` ディメンションを含まない、カーディナリティの低い新しいメトリクスに集約します。その後、不要になった高カーディナリティの生のメトリクスを削除します。

**1.** Splunk Observability Cloudで、**Metrics** → **Pipeline Automation** に移動します。

![Navigate to Pipeline Automation](../../images/pipeline_automation_nav.png?width=40vw)

**2.** ページ上部の行にある **Pipeline Management** を選択します。

**3.** **Pipeline Management** ページで、**Choose a metric** ボタンをクリックします。

![Select Pipeline Management](../../images/pipeline_management_tab.png?width=40vw)

**4.** **Choose a metric** ポップアップで、Ingest Processor Pipelineで作成したメトリクスの名前（例: `k8s_audit_2`）を入力し、**Choose** をクリックします。

![Enter Metric Name](../../images/choose_metric_search.png?width=40vw)

**5.** **Ingestion** セクションで、**Raw MTS** の横にある **Edit** をクリックします。

![Edit Raw MTS](../../images/edit_ingest_pipeline.png?width=40vw)

{{% notice title="情報" style="info" icon="info" %}}
このページに表示されているメトリクスパイプラインを少し確認してください。現時点では、**Raw MTS** と **Real-time MTS** の数は同じです。これは、まだ集約ルールやルーティングルールを作成していないため、送信したすべての生のMTSが保存され、リアルタイムで利用できる状態にあるからです。次の手順でルールを追加しながら、適用した最適化を反映してこれらの値がどのように変化するかを確認してください。
{{% /notice %}}

**6.** **Update raw data routing** モーダルで、**Dropped** を選択します。これにより、受信したメトリクスデータはSplunk Observability Cloudに保存される前に破棄されます。特定のMTSを復元する必要が生じた場合は、ルーティング例外ルールを使用してリアルタイムに再ルーティングできます。**Update** をクリックし、次に **Enable** をクリックして更新を有効にします。

![Drop Raw Data Routing](../../images/drop_raw_data_routing.png?width=40vw)

**7.** **Added by rule** セクションで、**+ Add** をクリックして新しい集約ルールを作成します。

![Add Aggregation Rule](../../images/add_aggregation_rule.png?width=40vw)

**8.** **Create aggregation rule** モーダルで、名前に `Drop unique auditID` と入力します。

**9.** **Select dimensions** セクションで、ドロップダウンの値を **Keep** から **Drop** に変更し、検索バーを使用して **auditID** を選択します。

{{% notice title="注意" style="info" icon="info" %}}
集約されたメトリクス用に新しいメトリクス名が作成されることに注目してください。この新しいメトリクスは、有用なディメンションをすべて保持したまま、一意の `auditID` を含みません。この集約されたメトリクスは、次のセクションで可視化を作成するときに使用します。
{{% /notice %}}

**10.** **Data volume** セクションを確認します。ここには、集約前の **Raw MTS** と **Aggregated MTS** が表示されます。`auditID` ディメンションを削除した結果、MTSがどれだけ削減されるかを正確に確認できます。これが取り戻せる使用量であり、取り込みエンドポイントでは何も変更していません。

**11.** **Create** をクリックします。

![Create Aggregation Rule](../../images/create_aggregation_rule.png?width=40vw)

{{% notice title="注意" style="info" %}}
これで、メトリクスをカーディナリティの低い新しいメトリクスに集約し、一意の `auditID` ディメンションを含む生のメトリクスを削除しました。これらはすべてSplunk Observability CloudのUIから行い、Ingest Processor Pipelineやデータを送信しているシステムには一切変更を加えていません。

次のステップでは、集約されたメトリクスを使用して可視化を作成します。
{{% /notice %}}

{{% /exercise %}}
