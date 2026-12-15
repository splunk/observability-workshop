---
title: メトリクスとログを相関させる
linkTitle: 4.1 メトリクスとログを相関させる
weight: 3
authors: ["Tim Hard"]
time: 5 minutes
draft: false
---

このセクションでは、**OpenTelemetry** が提供する堅牢な命名規則によって実現される、メトリクスとログのシームレスな相関を詳しく見ていきます。**Splunk Observability Cloud** でOpenTelemetryを活用することで、サイト信頼性エンジニア（SRE）やオペレーターにとって問題のトラブルシューティングが大幅に効率化されることを実演します。この連携により、さまざまなテレメトリソースにまたがるデータのコンテキストを把握するために、手作業で情報を相関させる必要はなくなります。SREやオペレーターは必要なコンテキストにすぐにアクセスでき、問題を迅速に特定して解決できるため、システムの信頼性とパフォーマンスが向上します。

{{% exercise title="Podのログを表示する" %}}
前のセクションで作成した **Kubernetes Pods Dashboard** には、KubernetesクラスターのすべてのPodのログを表示するチャートがすでに含まれています。この積み上げ棒グラフでは、ログエントリーがコンテナごとに分けて表示されます。特定のログエントリーを表示するには、次の手順を実行します。

1. **Kubernetes Pods Dashboard** で、棒グラフのいずれかをクリックします。選択したコンテナの最新のログエントリーがモーダルで表示されます。

    ![K8s pod logs](../../images/k8s-pod-logs.png?width=40vw)

2. ログエントリーのいずれかをクリックします。

    ![K8s pod log event](../../images/k8s-pod-log-event.png?width=40vw)

    ここでは、すべてのフィールドと値を含むログイベント全体を確認できます。イベント内の **Search for fields** バーを使用すると、イベント内の特定のフィールド名や値を検索できます。

3. アプリケーションのデプロイ時に設定した都市名を入力します。

    ![K8s pod log field search](../../images/k8s-pod-log-field-search.png?width=40vw)

    イベントが `store.location` フィールドに絞り込まれます。この機能は、サイズの大きいログエントリーから環境固有のフィールドや値を探したり、`Error` や `Failure` などのキーワードを検索したりするのに便利です。

4. 右上の `X` をクリックしてイベントを閉じます。
5. **Pod log event rate** チャートの **Chart actions**（横に並んだ3つのドット）をクリックします。
6. **View in Log Observer** をクリックします。

![View in Log Observer](../../images/k8s-pod-loc.png?width=40vw)

**Log Observer** に移動します。次のセクションでは、ログイベントに基づくチャートを作成し、セクション [3.2 ダッシュボードのクローン](../../3-reuse-content-across-teams/2-clone-dashboards)でクローンした **K8s Pod Dashboard** に追加します。また、セクション [3.3 ダッシュボードのミラーリング](../../3-reuse-content-across-teams/3-mirror-dashboards)で作成したミラーダッシュボードにも、この新しいチャートが自動的に追加されることを確認します。

{{% /exercise %}}
