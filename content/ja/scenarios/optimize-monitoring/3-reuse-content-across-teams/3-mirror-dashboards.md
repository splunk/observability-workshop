---
title: ダッシュボードのミラーリング
linkTitle: 3.3 ダッシュボードのミラーリング
weight: 3
authors: ["Tim Hard"]
time: 5 minutes
draft: false
---

すぐに使えるダッシュボードは、監視対象のインフラストラクチャを詳細に可視化するだけでなく、ミラーリングもできます。組織全体のチームが使用する標準ダッシュボードを作成できるため、この機能は重要です。すべてのチームがダッシュボード内のチャートへの変更を確認でき、各チームのメンバーは自分たちの要件に合わせてダッシュボード変数やフィルターをカスタマイズできます。

{{% exercise title="ミラーダッシュボードを作成する" %}}

1. 前のステップで作成したKubernetes Podsダッシュボードを開いた状態で、ダッシュボードの右上にある **Dashboard actions** ボタン（3つの横並びのドット）をクリックし、**Add a mirror...** をクリックします。Dashboard Mirrorの設定モーダルが開きます。

    ![Mirror Dashboard Menu](../../images/mirror-dashboard-menu.png?width=40vw)

2. **My dashboard group** で自分のメールアドレスを検索して選択します。
3. （オプション）**Dashboard name override** でダッシュボード名を変更します。
4. （オプション）**Dashboard description override** にダッシュボードの説明を追加します。
5. **Default filter overrides** で `k8s.cluster.name` を検索し、自分のKubernetesクラスターの名前を選択します。
6. **Default filter overrides** で `store.location` を検索し、ワークショップのセットアップ時に入力した都市を選択します。
![Mirror Dashboard Config](../../images/mirror-dashboard-config.png?width=40vw)
7. **Save** をクリックします

新しく作成されたダッシュボードが表示されます。これは、前のセクションで作成したKubernetes Podsダッシュボードのミラーです。元のダッシュボードへの変更は、このダッシュボードにも反映されます。これにより、各チームは自分たちが関心を持つシステムについて、一貫性がありながらもチームに特化したビューを持つことができます。また、変更や更新を1か所で適用できるため、個々のダッシュボードをそれぞれ更新する場合と比べて、必要な作業を大幅に削減できます。

次のセクションでは、元のダッシュボードにログベースの新しいチャートを追加し、ダッシュボードのミラーも自動的に更新されることを確認します。
{{% /exercise %}}
