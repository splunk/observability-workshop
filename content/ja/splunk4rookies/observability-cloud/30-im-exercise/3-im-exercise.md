---
title: Infrastructure 演習 - パート3
linkTitle: パート3
weight: 3
time: 10 minutes
---

Navigatorの右側にある *Information Pane* や、下部にある *Related Content Pane* など、UIの他の部分を見てみましょう。

まず *Information Pane* を見てみましょう。このペインには、アラートや検出されたサービスの情報と、表示しているオブジェクトに関連するメタデータが表示されます。

![info pane](../images/k8s-info-pane.webp)

メタデータはメトリクスと一緒に送信され、問題を調査する際に傾向を特定するのに非常に役立ちます。たとえば、特定のオペレーティングシステムにデプロイされたときにPodが失敗する、といったケースです。

{{% exercise title="ノードのメタデータを読む" %}}

* メタデータから、ノードのオペレーティングシステムとアーキテクチャを特定できますか？

{{% /exercise %}}

前の演習で見たように、これらのフィールドは、チャートやNavigatorのビューを関心のあるメトリクスのサブセットに絞り込むのに非常に便利です。

UIのもう1つの機能が **Related content** です。

{{% notice title="Related Content" style="info" %}}

Splunk Observabilityのユーザーインターフェイスは、現在表示しているものに関連する追加情報を表示しようとします。
その良い例がKubernetes Navigatorで、このノード上で実行されていることが検出されたサービスについて、Information PaneにRelated Contentタイルを表示します。

{{% /notice %}}

**Information Pane** には、検出されたサービスとして、eコマースアプリケーションで使用している2つのデータベースのタイルが表示されているはずです。この **Related Content** を使ってみましょう。

{{% exercise title="Redisインスタンスを詳しく調べる" %}}

* まず、development namespaceのフィルターが有効になっていないことを確認します（Filter Paneの **x** をクリックするだけで削除できます）。Development Namespaceにはデータベースがないためです。
* **Redis** タイルにカーソルを合わせ、{{% button style="blue" %}}Goto all my Redis instances{{% /button %}} ボタンをクリックします。
* Navigatorのビューが、Redisインスタンス全体のビューに変わるはずです。
* 自分のクラスターで実行されているインスタンスを選択します（Redis Instancesペインで、**redis-[ワークショップ名]** という名前の青いリンクをクリックします）。
* これで自分のRedisインスタンスの情報だけが表示され、**Information Pane** も表示されているはずです。
* ここでもメタデータが表示されますが、**Related Content** タイルには、このRedisサーバーがKubernetes上のコンテナで実行されていることも表示されています。
* **Kubernetes** タイルをクリックして確認しましょう。
* Kubernetes Navigatorのコンテナレベルに戻っているはずです。
* ページ上部にクラスター名とノード名が表示され、最初に見ていたK8sクラスターに戻っていることを確認します。

{{% /exercise %}}

これでSplunk Observability Cloudのツアーは終了です。eコマースサイトに移動して、ショッピングをしてみましょう。
