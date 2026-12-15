---
title: ログベースのチャートを作成する
linkTitle: 4.2 ログベースのチャートを作成する
weight: 3
authors: ["Tim Hard"]
time: 5 minutes
draft: false
---

Log Observerでは、コードを書かずにログをクエリして、システムの問題の原因を突き止められます。また、ログからフィールドを抽出してログ処理ルールを設定し、データの到着時に変換したり、後で利用するためにInfinite LoggingのS3バケットへデータを送信したりすることもできます。Log Observerの機能について詳しくは、[What can I do with Log Observer?](https://docs.splunk.com/observability/en/logs/get-started-logs.html#logobserverfeatures) を参照してください。

このセクションでは、エラーを含むログに絞り込んだチャートを作成し、セクション [3.2 ダッシュボードのクローン](../../3-reuse-content-across-teams/2-clone-dashboards)でクローンした **K8s Pod Dashboard** に追加します。

{{% exercise title="ログベースのチャートを作成する" %}}
前のセクションで **K8s Pod Dashboard** から **Log Observer** にドリルダウンしたため、ダッシュボードは `k8s.cluster.name` フィールドと `store.location` フィールドによって自分のクラスターと店舗の所在地にすでに絞り込まれており、棒グラフは `k8s.pod.name` ごとに分割されています。エラーを含むログだけにダッシュボードを絞り込むには、次の手順を実行します。

**Log Observer** は、キーワードまたは特定のキーと値のペアで絞り込めます。

1. **Log Observer** の上部にある **Add Filter** をクリックします。
2. フィルターの種類として **Fields** が選択されていることを確認し、**Find a field...** 検索バーに `severity` と入力します。
3. フィールドの一覧から `severity` を選択します。

    重大度の一覧と、それぞれのログエントリー数が表示されます。
4. **Top values** でErrorにカーソルを合わせ、`=` ボタンをクリックしてフィルターを適用します。

    ![Log Observer: Filter errors](../../images/loc-filter-errors.png?width=40vw)

    ダッシュボードが重大度Errorのログエントリーだけに絞り込まれ、棒グラフはエラーを含むKubernetes Podごとに分割されます。次に、このチャートを **Kubernetes Pods Dashboard** に保存します。

5. **Log Observer** ダッシュボードの右上にある **Save** をクリックします。
6. **Save to Dashboard** を選択します。
7. **Chart name** フィールドにチャートの名前を入力します。
8. （任意）**Chart description** フィールドにチャートの説明を入力します。

    ![Log Observer: Save Chart Name](../../images/loc-save-chart-name.png?width=40vw)

9. **Select Dashboard** をクリックし、セクション [3.2 ダッシュボードのクローン](../../3-reuse-content-across-teams/2-clone-dashboards)でクローンしたダッシュボードの名前を検索します。
10. 自分のメールアドレスのダッシュボードグループにあるダッシュボードを選択します。

    ![Log Observer: Select Dashboard](../../images/loc-select-dashboard.png?width=40vw)

11. **OK** をクリックします。
12. **Chart type** で **Log timeline** を選択します。
13. **Save and go to the dashboard** をクリックします。

**Kubernetes Pods Dashboard** に移動し、作成したPodのエラーのチャートが表示されます。

![Log Errors Chart](../../images/k8s-pod-log-error-chart.png?width=40vw)

元の **Kubernetes Pods Dashboard** を更新したため、ミラーダッシュボードにもこのチャートが含まれます。自分のユーザーのダッシュボードグループの上部で、ミラー版のダッシュボードをクリックすると確認できます。

![Log Errors Chart](../../images/k8s-pod-select-dashboard.png?width=40vw)

**ここまでで、ダッシュボードのクローンやミラーの作成によってチーム間でデータを再利用する方法と、メトリクスとログを簡単に相関させる方法を確認しました。次は、インフラストラクチャ、サービス、アプリケーションに問題が発生したときにチームが通知を受け取れるよう、アラートを作成する方法を見ていきます。**

{{% /exercise %}}
