---
title: ITSI のサービスと KPI のレビュー
linkTitle: 5.2 ITSI のサービスと KPI のレビュー
weight: 2
time: 5 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

このセクションでは、前のステップで設定したContent Packとアラートインテグレーションによって作成されたサービスとエピソードを確認し、エンドツーエンドのパイプライン全体が正しく動作していることを確かめます。

{{% exercise title="サービスとエピソードを確認する" %}}

{{% notice style="info" %}}
IT Service Intelligence (ITSI) のService Insightsは、組織内のビジネスサービスと技術サービスのマッピングと監視を表します。ITSIにおけるサービスとは、組織に特定のサービスを提供するように構成された、相互に接続されたアプリケーションとホストの集まりです。ITSI Service Insightsは、デバイスとアプリケーション間の接続に基づいてこれらのサービスの依存関係をマッピングするため、問題のあるオブジェクトがサービス運用の他の部分に与える影響をすぐに把握できます。
{{% /notice %}}

**1.** **ITSI Service Analyzer** > **Default Service Analyzer** に移動します。インポートしたサービスが表示されます

**2.** Analyzerの名前を `Network Health by Location` に変更します

{{% notice style="Info" %}}
Treeビューには、各Catalyst Centerサイトとその配下のKPIのヘルスを含む、サービス階層全体が表示されます

![Service Analyzer Tree View](../../images/service-analyzer.png?width=40vw)
{{% / notice %}}

**3.** 右側の **Tree** をクリックします

**4.** **Filter Services** に **United States** を追加します

**5.** 期間を **Last 1 hour** に、**Auto Refresh** を **1 minute** に設定します

{{% notice style="Info" %}}
United Statesでフィルタリングし、Auto Refreshを設定すると、すべてのロケーションのサイトヘルスをライブで確認できます

![Episode Review](../../images/service-kpis.png?width=40vw)
{{% / notice %}}

**6.** **Save** をクリックします。表示が下の図と同じになっているはずです

**7.** **Alerts and Episodes** をクリックします

**8.** 最も新しく作成されたエピソードを選択します

**9.** **Episode details** で、使用された **Aggregation Policy** が前のステップで作成したNEAPであることを確認します

{{% notice style="Info" %}}
カスタムNEAPによって作成されたエピソードは、Catalyst CenterとSolarWindsのアラートを、サイト名の付いた単一のエピソードにまとめてグループ化します

![Alerts and Episodes](../../images/episode-review.png?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="よくできました！" %}}
パイプライン全体が確認できました。サービスとその依存関係が設定され、KPIが計算され、カスタムNEAPがベンダーをまたいだアラートをサイトごとにグループ化しています。

次のセクションに進み、このシナリオをウォークスルーします。
{{% / notice %}}

{{% /exercise %}}
