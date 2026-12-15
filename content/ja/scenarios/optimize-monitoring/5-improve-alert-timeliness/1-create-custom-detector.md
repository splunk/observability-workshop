---
title: カスタムディテクターを作成する
linkTitle: 5.1 カスタムディテクターを作成する
weight: 5
authors: ["Tim Hard"]
time: 10 minutes
draft: false
---

Splunk Observability Cloudには、特定の条件が満たされたときに状況を把握できるよう、ディテクター、イベント、アラート、通知の仕組みが用意されています。EC2インスタンスのCPU使用率が上限に達すると予測される場合など、よくある問題のパターンが発生したときに自動的に検知する、組み込みの **AutoDetect Detectors** が多数あります。さらに、より最適化された、または特定の用途向けの検知が必要な場合は、カスタムディテクターを作成することもできます。たとえば、このKubernetesクラスターを管理するOpsチームのSlackチャンネルやメールアドレスに、Podのメモリ使用率が85% に達したときにメッセージを送信したい場合です。

{{% exercise title="カスタムディテクターを作成する" %}}
このセクションでは、使用率が85% を超えるとトリガーされるディテクターを **Pod Memory Utilization** に対して作成します。

1. セクション [3.2 ダッシュボードのクローン](../../3-reuse-content-across-teams/2-clone-dashboards)でクローンした **Kubernetes Pods Dashboard** で、**Memory usage (%)** チャートの **Get Alerts** ボタン（ベルアイコン）をクリックし、**New detector from chart** をクリックします。

    ![New Detector from Chart](../../images/new-detector.png?width=40vw)

2. **Create detector** で、ディテクター名に自分のイニシャルを追加します。

    ![Create Detector: Update Detector Name](../../images/create-detector-name.png?width=40vw)

3. **Create alert rule** をクリックします。

    条件は1つ以上のルールとして表現され、ルールの条件が満たされるとアラートがトリガーされます。重要なのは、同じディテクターの設定に複数のルールを含められることです。これにより、作成・管理が必要なアラートの総数を最小限に抑えられます。このディテクターがどのシグナルに対してアラートを出すかは、**Alert On** 列のベルアイコンで確認できます。この例では、このKubernetesクラスターで稼働しているPodのメモリ使用率に対してアラートを出します。

    ![Alert Signal](../../images/alert-signals.png?width=60vw)

4. **Proceed To Alert Conditions** をクリックします。

    アラート対象のメトリクスには、組み込みのアラート条件を数多く適用できます。単純な静的しきい値から、「50,000個のコンテナのいずれかで、メモリ使用量が過去のベースラインから逸脱していないか」といった複雑な条件まで設定できます。

    ![Alert Conditions](../../images/alert-conditions.png?width=60vw)

5. **Static Threshold** を選択します。
6. **Proceed To Alert Settings** をクリックします。

    この例では、いずれかのPodのメモリ使用率が85% を超えたときにアラートをトリガーします。アラート条件を設定すると、その設定が過去のデータに対してバックテストされます。これにより、アラートの設定が正確かどうか、つまり定義した条件でアラートがトリガーされるかどうかを確認できます。アラートのノイズが多すぎないかを確認する方法としても役立ちます。

    ![Alert Settings](../../images/alert-settings.png?width=60vw)

7. **Threshold** フィールドに85と入力します。
8. **Proceed To Alert Message** をクリックします。

    次に、このアラートの重大度を設定し、Runbookへのリンクや対応方法の短いヒントを含め、アラートの詳細に含めるメッセージをカスタマイズできます。メッセージには実際のデータのフィールドをパラメータとして含められます。この例では、追加のコンテキストとして、Podが稼働しているKubernetesノードや、アプリケーションのデプロイ時に設定した `store.location` を含めるとよいでしょう。

    ![Alert Message](../../images/alert-message.png?width=60vw)

9. **Proceed To Alert Recipients** をクリックします。

    アラートがトリガーされたときの送信先を選択できます。送信先には、チーム、特定のメールアドレス、またはServiceNow、Slack、Splunk On-Call、Splunk ITSIなどの他のシステムを指定できます。また、アラートでWebhookを実行することもできます。これにより、自動化を活用したり、自社開発のチケット管理ツールなど、他の多くのシステムと連携したりできます。**このワークショップでは受信者を追加しないでください**

    ![Alert Recipients](../../images/alert-recipients.png?width=60vw)

10. **Proceed To Alert Activation** をクリックします。

    ![Activate Alert](../../images/alert-activate-alert.png?width=60vw)

11. **Activate Alert** をクリックします。

    ![Activate Alert Message](../../images/alert-activation.png?width=40vw)

    このディテクターのNotification Policyに受信者が含まれていないため、警告が表示されます。この警告は無視してかまいません。

12. **Save** をクリックします。

    ![Activate Alert Message](../../images/alert-new-detector.png?width=60vw)

    新しく作成したディテクターに移動し、トリガーされたアラートを確認できます。

13. 右上の **Close** をクリックして、ディテクターを閉じます。

このディテクターはこのチャートに対して設定されているため、ディテクターのステータスとトリガーされたアラートはチャートに自動的に表示されます。

![Alert Chart](../../images/alert-chart.png?width=40vw)

**お疲れさまでした。Pod のメモリ使用率が 85% を超えるとトリガーされるディテクターを作成できました。数分後には、ディテクターがいくつかのアラートをトリガーするはずです。チャート内のディテクター名をクリックすると、トリガーされたアラートを確認できます。**

{{% /exercise %}}
