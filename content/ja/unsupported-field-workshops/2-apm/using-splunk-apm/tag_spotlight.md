---
title: 2.2 Tag Spotlight
linkTitle: 2.2 Tag Spotlight
weight: 3
---

## Tag Spotlight

画面の右側で **Tag Spotlight** までスクロールし、ドロップダウンで **Top Across All Indexed Tags** が選択されていることを確認してから、下のスクリーンショットに示すフルスクリーンボタンをクリックします。

![Tag Spotlight](../../images/tag-spotlight.png)

Tag Spotlightのページが表示されます。このページでは、アプリケーションの上位のタグと、それぞれに対応するエラー率とリクエスト率を確認できます。

**version** スパンタグではバージョン `350.10` のエラー率が100%になっており、**tenant.level** スパンタグでは3つのテナント（Gold、Silver、Bronze）すべてにエラーが発生していることに注目してください。

![Tag Spotlight Dashboard](../../images/tag-spotlight-dashboard.png)

Tag Spotlightのページはインタラクティブで、目的のタグをクリックするだけでフィルターとして追加できます。**tenant.level** の下にある **gold** をクリックして、フィルターとして追加します。追加すると、ページには **tenant.level** が **gold** のデータだけが表示されます。

![Gold Tenant](../../images/gold-tenant.png)

Tag Spotlightは、データを分析して傾向を見つけるのに非常に便利です。Goldテナントでは、リクエストの総数のうち55件がエラーになっていることがわかります（この数はワークショップによって異なります）。

これをversionタグと関連付けると、バージョン `350.10` が55件、バージョン `350.9` が17件のリクエストを処理したことがわかります。つまり、バージョン `350.10` を経由したリクエストはすべてエラー状態になったということです。

**paymentservice** のバージョン `350.10` からのリクエストはすべてエラーになるという仮説をさらに検証するために、タグセレクターを使用してフィルターを別のテナントに変更できます。フィルターを **gold** テナントから **silver** テナントに変更します。

![Silver Tag Filter](../../images/silver-tag-filter.png)

ここでも、**silver** テナントでエラーになったリクエストの数を確認し、バージョン番号と関連付けることで、同様の分析を行えます。**silver** テナントのエラー数が、バージョン `350.10` のリクエスト数と一致していることに注目してください。  

![Silver Tenant](../../images/silver-tenant.png)

Tag Spotlightでは、リクエスト率とエラー率だけでなく、サービスごとのレイテンシーも確認できます。そのためには、Latencyボタンを選択し、Silverテナントのタグを削除して、Payment Service全体のレイテンシーを表示します。

![Latency](../../images/latency.png)

右端の **Clear All** の下にある **X** ボタンを押して、サービスマップに戻ります。

右上にある **Services by Error Rate** グラフのピンク色の線上の任意の場所をクリックします。選択すると、トレースの例の一覧が表示されます。開始操作（initiating operation）が **frontend: POST /cart/checkout** であるトレースの例を1つクリックします。
