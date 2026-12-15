---
title: 1.1 APM データの検証
weight: 2
time: 5 minutes
---

## 1. RED メトリクス

**Dashboards → All Dashboards → APM Services → Service** に移動します。ここでOnline BoutiqueアプリケーションのREDメトリクス（Rate、Error、Duration）を確認できます。

これには、アプリケーション環境の名前を知る必要があります。このワークショップでは、すべての環境が `<instance>-workshop` を使用します。

`instance` を確認するには、AWS/EC2インスタンスで以下のコマンドを実行します

{{< tabs >}}
{{% tab title="Echo Instance" %}}

``` bash
echo $INSTANCE-workshop
```

{{% /tab %}}
{{% tab title="Output Example" %}}

``` text
bdzx-workshop
```

{{% /tab %}}
{{< /tabs >}}

前のステップで確認した環境を選択し、`frontend` サービスを選択して、時間をPast 15 minutesに設定します。

![APM Dashboard](../../images/online-boutique-service-dashboard.png)

この自動生成されたダッシュボードを使用して、RED（Rate、Error、Duration）メトリクスによりサービスの健全性を監視できます。さまざまなパフォーマンス関連のチャートに加え、基盤となるホストやKubernetes Pod（該当する場合）の相関情報も提供されます。

このダッシュボードのさまざまなチャートを探索してみてください。

---

## 2. APM メトリクス

左側のメニューカードで **APM** をクリックすると、APM Overviewダッシュボードが表示されます

![select APM](../../images/online-boutique-apm.png)

右側の **Explore** を選択し、先ほど確認した環境を選択して、時間を15 minutesに設定します。これにより、Online Boutiqueアプリケーションの自動生成されたDependency/Service Mapが表示されます。

以下のスクリーンショットのように表示されるはずです

![Online Boutique in APM](../../images/online-boutique-map.png)

ページ下部の凡例は、Dependency/Service Mapのさまざまな可視化の説明です。

![APM Legend](../../images/apm-legend.png)

* サービスリクエスト、エラーレート、ルートエラーレート
* リクエストレート、レイテンシー、エラーレート

また、このビューでは、全体的なErrorレートとLatencyレートの時系列チャートを確認できます。

## 3. OpenTelemetry Dashboard

OpenTelemetry Collectorがデプロイされると、プラットフォームは自動的にOpenTelemetry Collectorメトリクスを表示する組み込みダッシュボードを提供します。

左上のハンバーガーメニューから **Dashboards → OpenTelemetry Collector** を選択し、ページの一番下までスクロールして、メトリクスとスパンが送信されていることを確認します

![OpenTelemetry Collector dashboard](../../images/otel-dashboard.png)

## 4. OpenTelemetry zpages

送信されているトレースをデバッグするには、zpages拡張機能を使用できます。[zpages][zpages] はOpenTelemetry Collectorの一部であり、トラブルシューティングと統計のためのライブデータを提供します。

{{% expand title="{{% badge style=primary icon=star %}}**Ninja** - EC2インスタンスでzPagesにアクセス{{% /badge %}}" %}}
{{% notice style="blue" %}}
zPagesはEC2インスタンスのIPアドレスのポート `55679` で利用できます。Webブラウザで新しいタブを開き、`http://{==EC2-IP==}:55679/debug/tracez` を入力すると、zpagesの出力を確認できます。

または、シェルプロンプトからテキストベースのブラウザを実行できます

``` bash
lynx http://localhost:55679/debug/tracez
```

{{% /notice %}}
{{% /expand %}}

ワークショップのインストラクターがzPagesにアクセスするためのURLを提供します。このURLをブラウザに入力すると、zPagesの出力が表示されます。

[zpages]: https://github.com/open-telemetry/opentelemetry-specification/blob/main/experimental/trace/zpages.md#tracez

![zpages](../../images/zpages.png)
