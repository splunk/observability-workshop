---
title: 4. Tag Spotlight
weight: 4
---

**Tag Spotlight** を使うと、RUMデータに付与されたタグを調べられます。タグは各インタラクションを説明するキーと値のペアで、ワークフロー名、アプリケーション、環境、ブラウザ、オペレーティングシステム、場所などがあります。
パネルには、各タグで最も多い値と、それに関連するパフォーマンスのパーセンタイル（**P50**、**P75**、*P99* など）が表示されます。値を選択すると、クエリを書かずにフィルターとして追加できます。これにより、アプリケーション全体の概要から、特定のワークフローやユーザーセッションのグループへと、データを簡単に絞り込めます。

{{% exercise title="遅いPlaceOrderセッションを見つける" %}}

この演習では、**Tag Spotlight** を使って **PlaceOrder** ワークフローに絞り込みます。次に **Related Sessions** を開き、並べ替えて最も遅いインタラクションを見つけます。

![RUM Tag Spotlight](../images/rum-tag-spotlight.webp)

* 時間枠を **Last 1 hour** **(1)** に変更します。

* **Custom Workflow Name** チャートを見つけ、リストから **PlaceOrder** **(2)** を探してクリックし、ポップアップウィンドウで **Add to filter** **(3)** を選択して、ページにフィルターを適用します。
* ページ上部のフィルターペインの末尾に **PlaceOrder** フィルターが表示されていることを確認します **(1)**。  
チャートと結果は、このワークフローに関連するインタラクションに絞り込まれます。**Related Sessions** タブは **Tag Spotlight** の隣にあります。

![RUM Related Sessions](../images/rum-user-sessions.webp)

* **Related Sessions** タブ **(4)** を選択します。
* 最も長い所要時間が一番上に表示されるまで、**Duration** 列の見出し **(5)** を選択します。*下向きの矢印* は、結果が長い順に並べ替えられていることを示します。

* これで、**PlaceOrder** ワークフローを含む **Related Sessions** のリストが、最も遅いインタラクションから順に表示されました。結果は、**Related Sessions** タブを開く前にPlaceOrderタグで絞り込まれています。*OS version* や *browser version* など、さらにフィルターを適用してデータを絞り込むこともできます。

{{% /exercise %}}
