---
title: ショッピングに行きましょう 💶
linkTitle: 2. オンラインブティックでのショッピング
weight: 2
time: 5 minutes
description: オンラインブティックのウェブアプリケーションを操作して、Splunk Observability Cloud用のデータを生成します
---

{{< presenter title="所要時間" >}}
参加者がこのセクションを終えるまで、約10分を見込んでください。
{{< /presenter >}}

{{% notice icon="user" style="orange" title="ペルソナ" %}}

皆さんは、次の目新しいアイテムを有名なオンラインブティックで購入したいと思っている**おしゃれな都会人**です。オンラインブティックは、ヒップスターが求めるものがすべてそろう場所だと聞いています。

{{% /notice %}}

{{% exercise title="ショッピングで気分転換" %}}

- アプリケーションはデプロイ済みで、インストラクターがオンラインブティックのウェブサイトへのリンクを案内します（例: `http://<s4r-workshop-i-xxx.splunk>.show:81/`）。ポート81に到達できない場合は、ポート80と443も使用できます。
- オンラインブティックを閲覧し、いくつかの商品をカートに追加して、精算を完了します。
- アプリケーションに意図的に組み込まれたパフォーマンスの問題を表面化させるため、これを少なくとも3〜5回繰り返します。

{{< quiz question="精算プロセス全体は、本来ミリ秒単位で完了するはずです。精算プロセスについて何か気づいたことはありますか？" >}}
{{< quiz-option correct=true >}}ときどき遅い。{{< /quiz-option >}}
{{< quiz-option >}}常に一瞬で完了する。{{< /quiz-option >}}
{{< quiz-option >}}精算が一度も完了しなかった。{{< /quiz-option >}}
{{< quiz-feedback >}}
**ときどき遅い！**
{{< /quiz-feedback >}}
{{< /quiz >}}

- 精算プロセスが遅いと、ユーザーはストレスを感じます。これは顧客満足度に直接影響するため、この問題の調査と解決を優先すべきです。

{{% image src="images/shop.webp" align="center" %}}

{{% /exercise %}}

次のページでは、Splunk Observability Cloudを使い始め、**Splunk Real User Monitoring (RUM)** でデータがどのように見えるかを確認しましょう。
