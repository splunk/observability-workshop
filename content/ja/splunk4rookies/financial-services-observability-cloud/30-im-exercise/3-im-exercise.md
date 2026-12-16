---
title: Infrastructure 演習 - パート 3
linkTitle: パート 3
weight: 3
time: 10 minutes
---

UIのほかの部分も見てみましょう。たとえば、ナビゲーターの右側にある *Information Pane* や、下部にある *Related Content Pane* です。

まず *Information Pane* を見てみましょう。このペインには、アラートと検出されたサービスの情報、そして表示しているオブジェクトに関連するメタデータが表示されます。

![info pane](../images/k8s-info-pane.webp)

メタデータはメトリクスとともに送信され、問題を調査する際の傾向の特定に非常に役立ちます。たとえば、特定のオペレーティングシステムにデプロイしたときにだけPodが失敗する、といったケースです。

{{% exercise %}}

* メタデータから、ノードのオペレーティングシステムとアーキテクチャを特定できますか？

{{% /exercise %}}

前の演習で見たように、これらのフィールドは、チャートやナビゲーターの表示を、関心のある特定のメトリクスのサブセットに絞り込むのにとても役立ちます。

UIのもう1つの機能が **Related content** です。

{{% notice title="Related Content" style="info" %}}

Splunk Observabilityのユーザーインターフェイスは、現在表示しているものに関連する追加情報を表示しようとします。
その好例がKubernetes Navigatorで、このノード上で動作していることが検出されたサービスについて、Information PaneにRelated Contentのタイルを表示します。

{{% /notice %}}

**Information Pane** に、検出されたサービスのタイルが2つ表示されているはずです。eコマースアプリケーションが使用している2つのデータベースです。この **Related Content** を使ってみましょう。

{{% exercise %}}

* まず、development namespaceのフィルターが有効になっていないことを確認します（Development Namespaceにはデータベースがないため、**x** をクリックしてフィルターペインから削除します）。
* **Redis** タイルにカーソルを合わせ、{{% button style="blue" %}}Goto all my Redis instances{{% /button %}} ボタンをクリックします。
* ナビゲーターの表示が、Redisインスタンス全体のビューに切り替わります。
* 自分のクラスターで動作しているインスタンスを選択します（Redis Instancesペインで、**redis-[the name of your workshop]** という名前の青いリンクをクリックします）。
* 自分のRedisインスタンスの情報だけが表示され、**Information Pane** も表示されているはずです。
* ここでもメタデータが表示されていますが、UIの **Related Content** タイルには、このRedisサーバーがKubernetes上で動作するコンテナ内で実行されていることも示されています。
* **Kubernetes** タイルをクリックして確認しましょう。
* Kubernetes Navigatorのコンテナレベルに戻っているはずです。
* ページ上部にクラスター名とノード名が表示されていて、最初に見ていたK8sクラスターに戻っていることを確認します。

{{% /exercise %}}

これでSplunk Observability Cloudのツアーは終わりです。eコマースサイトに行って、買い物をしてみましょう。
