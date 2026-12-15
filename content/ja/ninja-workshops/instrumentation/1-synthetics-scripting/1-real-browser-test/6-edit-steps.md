---
title: 1.6 テストステップの編集
weight: 6
---

Chrome Recorderから取り込んだステップには、デフォルトで **"Go to URL"** や **"Click on `<button>`"** のような汎用的な名前が付いています。テストを作成している間はそれでも構いませんが、ステップが失敗し、同僚が午前3時にアラートを見つめている状況では、**"Step 3 failed: Click on `<button>`"** は何の役にも立ちません。**"Step 3 failed: Add to Cart"** なら、ユーザージャーニーのどこでリグレッションが起きているかが正確に分かります。

ステップ名は次の場所にも表示されます。

- Synthetic Monitoringの実行結果のUI（ステップごとのウォーターフォール、スクリーンショット）
- ディテクターのアラートメッセージと通知
- `synthetic.step` でフィルタリングする、リンクされたObservability Cloudのダッシュボード

少し時間をかけて、読みやすい名前にしておく価値があります。

ステップを編集するには、{{< button >}}+ Edit steps or synthetic transactions{{< /button >}} ボタンをクリックします。

![Edit steps](../../img/edit-steps.png)

4つのステップそれぞれに意味のある名前を付けます。

- **Step 1** — **Go to URL** を **HomePage - Online Boutique** に置き換えます。
- **Step 2** — **Select Vintage Camera Lens** と入力します。
- **Step 3** — **Add to Cart** と入力します。
- **Step 4** — **Place Order** と入力します。

![Step names](../../img/step-names.png)

{{% notice title="ヒント — Synthetic Transactions" style="info" %}}
同じパネルで、複数のステップを **synthetic transaction** にまとめることもできます。これは、1つのタイミングとして追跡したいジャーニーの一部に名前を付けたものです（例: カート、支払い、注文確認のステップをまとめた「Checkout」）。トランザクションは実行のウォーターフォールに独立した行として表示され、チャートやアラートに使える独立したメトリクスにもなります。ここでは作成しませんが、重要なサブフローを実行時間全体とは別にモニタリングするための強力なパターンです。
{{% /notice %}}

{{% button style="blue" %}}< Return to test{{% /button %}} をクリックしてテスト設定ページに戻り、{{% button style="blue" %}}Save{{% /button %}} をクリックしてテストを保存します。

テストダッシュボードに戻ります。数分後、最初の結果が **Performance KPIs** の散布図に表示され始めます。

![Scatterplot](../../img/scatterplot.png)

## 散布図の読み方

散布図の各ドットは1回のテスト実行を表します。

- **X軸** は時間です。新しい実行ほど右側にあります。
- **Y軸** は実行時間（秒）です。低いほど高速です。
- **色** はロケーションを表します。このワークショップでは3つの系列（N. Virginia、London、Melbourne）が表示されます。

上部のコントロールでは、**時間範囲**、**集計間隔**（5m、1hなど）、**スケール**（線形または対数。あるロケーションが他よりはるかに遅い場合は対数が便利です）、**ロケーションフィルター**、プロットする **メトリクス**（デフォルトは実行時間ですが、個々のWeb Vitalに切り替えられます）を変更できます。

時間の経過とともに、2つのパターンに注目してください。1つは実行時間の *ステップ状の変化*（急な段差。サイトまたはその依存関係で何かが変わった。通常はデプロイかCDNの設定）、もう1つはロケーション間の *ばらつき* の拡大（リージョンの問題。CDNエッジ、リージョンの依存関係、DNSの問題）です。

**おめでとうございます！** Splunk Synthetic MonitoringでReal Browser Testの作成に成功しました。次に、1回の実行をクリックして、Syntheticsが記録したすべての情報を詳しく見ていきます。
