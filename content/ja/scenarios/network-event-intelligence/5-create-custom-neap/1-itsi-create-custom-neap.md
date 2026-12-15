---
title: ITSI カスタム NEAP の作成
linkTitle: 5.1 ITSI カスタム NEAP の作成
weight: 1
time: 10 minutes
authors: ["Chris Putnam", "Sam Scudere-Weiss", "Tim Hard"]
---

前のステップでCatalyst CenterとSolarWindsのインバウンド通知ルールを設定したため、まもなくそれらのソースに対してエピソードが生成されるようになります。ITSIがデフォルトの集約ポリシーを適用していることに気付くかもしれません。これはアラートをソース別にグループ化することで、手軽に集約の効果を得られるようにするものです。しかし、このデータセットではエピソードをロケーション別にグループ化したいと考えています。これにより、Catalyst CenterとSolarWindsのアラート間の相関が可能になり、ITSIイベント管理の差別化機能となります。

{{% exercise title="カスタムNEAPの作成" %}}

**1.** **Alerts and Episodes** に移動します。最近作成されたエピソードを確認します。アラートのグループ化に **Default Aggregation Policy** が使用されていることに注目してください。この環境での障害シナリオは30分サイクル（15分間正常、15分間異常）で動作しているため、エピソードが表示されるまで最大15分かかる場合があります。

{{% notice style="Info" %}}
Alerts and Episodesビューには、現在のすべてのNotable Eventと、それらがグループ化されたエピソードが表示されます

![Alerts and Episodes](../../images/alerts-and-episodes.png?width=40vw)
{{% / notice %}}

**2.** **Configuration** > **Event Management** > **Notable Event Aggregation Policies** に移動します。

**3.** 右上の **Create Notable Event Aggregation Policy** をクリックします。

{{% notice style="Info" %}}
ITSIには複数の組み込みポリシーが含まれています。ここでは、複数のベンダーからのネットワークサイトアラートをグループ化するための新しいポリシーを作成します

![Create NEAP](../../images/create-neap.png?width=40vw)
{{% / notice %}}

**4.** **Filtering Criteria and Instructions** に `orig_sourcetype` matches `cisco:dnac:issue` を追加します。

**5.** **Add Rule (OR)** をクリックし、`orig_sourcetype` matches `solarwinds:alert:hec` を入力します。

**6.** **Group alerts episodes based on...** で `host` を `subcomponent` に置き換えます。

**7.** デフォルトの **Break Episode** スタンザを **If the flow of events into the episode is paused for** に置き換え、**600 seconds** を使用します。

{{% notice style="info" %}}
ブレーク条件が満たされると、現在のエピソードにはイベントを追加できなくなり、次のNotable Eventから新しいエピソードが開始されます。例: 次のイベントが発生した場合にエピソードをブレーク: message matches **status** `Normal`。このルールは、問題が解決されたことを示す正常なNotable Eventを受信するとエピソードをブレークします。
{{% /notice %}}

{{% notice style="Info" %}}
フィルタリング条件は、このポリシーが適用されるアラートソースを定義し、グループ化フィールドはエピソードの形成方法を決定します

![Filtering Criteria](../../images/filtering-criteria.png?width=40vw)
{{% / notice %}}

{{% notice style="info" %}}
IT Service Intelligence (ITSI) のEvent iQは、機械学習アルゴリズムを使用してフィールド値を比較し、Notable Eventをエピソードに相関させます。イベントを相関させるための手動属性を定義する代わりに、グループ化ポリシーで使用する正しい属性を自動的に識別できます。ITSIにアラートをオンボードした後、アラートをフィルタリングする条件を設定し、Event iQを使用して過去のイベントデータの分析に基づいてイベント相関ポリシーを作成できます。

ワークフローでEvent iQを使用すると、自動化されたアラート監視の迅速なセットアップ、アラートノイズの削減、イベントアクションの実行が容易になります。さらに、アルゴリズムは環境のアラートニーズに合わせて継続的にチューニングできます。
{{% /notice %}}

**8.** **Episode Information** を展開します。

* **Episode Title** を **Static Value** に設定し、`Network Issue Impacting: %subcomponent%` を入力します
* **Episode Severity** を **Same as the highest Severity** に設定します
* 右上の **Next** をクリックします

{{% notice style="Info" %}}
エピソードタイトルに %subcomponent% を使用すると、このポリシーで作成されるすべてのエピソードに影響を受けるサイト名が自動的に入力されます

![Episode Information](../../images/episode-information.png?width=40vw)
{{% / notice %}}

**9.** **Action Rules** を設定します。

{{% notice style="info" %}}
集約ポリシー内にアクションルールを設定して、エピソードのアクティベーション条件が満たされたときに自動アクションを実行します。アクションルールはオプションであり、集約ポリシーごとに複数定義できます。
{{% /notice %}}

* ルールを追加: If **all event severities are** でドロップダウンから **Normal** を選択し、**60 seconds** を入力します
* Then **Change severity to** でドロップダウンから **Normal** を選択し、**Change status to** > **Resolved** を選択します
* **Next** をクリックします

{{% notice style="Info" %}}
アクションルールにより、すべての関連アラートが正常に戻ったときにエピソードが自動的に解決され、手動トリアージが削減されます

![Action Rules](../../images/action-rules.png?width=40vw)
{{% / notice %}}

**10.** **Policy Title** に `Network Events by Location` を入力します。Statusの **Enabled** をクリックします。**Next** をクリックします。

{{% notice style="Info" %}}
ポリシーを即座に有効にして、保存後すぐに受信アラートのグループ化を開始します

![Policy Title](../../images/policy-title.png?width=40vw)
{{% / notice %}}

{{% notice style="Primary" title="お疲れ様でした！" %}}
カスタムNEAPがアクティブになりました。同じサイトを共有するCatalyst CenterとSolarWindsのアラートは、影響を受けるロケーション名がタイトルに付いた単一のエピソードにグループ化されます。

次のセクションに進み、エンドツーエンドの設定全体を検証しましょう。
{{% / notice %}}

{{% /exercise %}}
