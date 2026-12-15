---
title: タグでコンテキストを追加する
linkTitle: 2.2 タグでコンテキストを追加する
weight: 3
authors: ["Tim Hard"]
time: 3 minutes
draft: false
---

[OpenTelemetry Demo Application をデプロイした](../getting_started/2-deploy-application/)際（このワークショップの [はじめに](../getting_started/) セクション）に、好きな都市を入力するよう求められました。このワークショップでは、その値を使ってカスタムタグの価値を紹介します。

このワークショップでは、入力した都市を `store.location` というカスタムタグとして使用するようにOpenTelemetry Collectorがあらかじめ設定されています。このタグは、異なる地域で稼働するKubernetesクラスターを模擬するために使用します。このタグをフィルターとして使い、標準搭載のインテグレーションダッシュボードから、特定のチーム、アプリケーション、その他の環境の属性ごとのビューをすばやく作成する方法を紹介します。これにより、技術的負債を増やすことなく、チーム間でコンテンツを効率よく再利用できるようになります。

以下は、このCollectorに送信されるすべてのデータに `store.location` タグを追加するためのOpenTelemetry Collectorの設定です。つまり、すべてのメトリクス、トレース、ログに `store.location` タグが含まれ、この値を使って検索、フィルタリング、相関ができるようになります。

{{% notice title="ヒント" style="primary"  icon="lightbulb" %}}
**OpenTelemetry Collector** についてさらに詳しく知りたい場合は、Collectorの設定を実際に体験できる [**Self Service Observability**](../../self_service_observability/) ワークショップや、Collectorの各コンポーネントの内部動作を詳しく解説する [**OpenTelemetry Collector Ninja Workshop**](../../../../other/5-opentelemetry-collector) をご覧ください。
{{% /notice %}}

![OpenTelemetry Collector Configuration](../../images/otel-config.png?width=60vw)

この例ではタグにハードコードされた値を使っていますが、パラメータ化された値を使うこともできます。これにより、各ホスト、アプリケーション、処理のコンテキストに応じてタグを動的にカスタマイズできます。この柔軟性によって、関連するメタデータ、ユーザー固有の詳細、システムパラメータを取得でき、メトリクス、トレース、ログデータに豊富なコンテキストを付与しながら、分散システムのオブザーバビリティを高められます。

これで適切なコンテキストが揃いました。これまで説明してきたとおり、コンテキストはオブザーバビリティにとって欠かせないものです。それでは **Splunk Observability Cloud** に移動し、今設定したデータをどのように活用できるかを見ていきましょう。
