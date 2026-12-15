---
title: ユーザーセッション
linkTitle: 1. ユーザーセッション
weight: 1
time: 5 minutes
---

Splunk RUMにおける **セッション** とは、アプリ上でのユーザーの連続した活動期間です（最長4時間で、一定時間操作がないか、アプリを閉じると終了します）。RUMセッションは、ファネルや機能の利用状況の時系列などの分析の基になります。

**Session details** には、メタデータ、リプレイイベント、Spanのウォーターフォール（ロード、リクエスト、カスタムイベント、Web Vitals、エラー）が表示されます。詳しくは[Splunk RUMの主要な概念](https://help.splunk.com/en/splunk-observability-cloud/digital-experience-monitoring/real-user-monitoring/key-concepts-in-splunk-rum)を参照してください。

{{% exercise title="開いているユーザーセッションを確認する" %}}

すでに開いているユーザーセッションを使用するか、新しいセッションを開きます。

* **Session details** で、概要（**Session ID**、開始時刻、**duration**、クライアント/OS）を確認します。

* **Session Events** でいくつかのイベントをクリックし、イベントリストとリプレイが同期して動くことを確認します。
* ユーザーが **Place order** したイベント（または最も長いページ）を選択します。Spanのリストで、次の例を探します。
  * **document load** または **page** のSpan
  * **fetch/XHR**（ネットワークリクエスト）のSpan
  * **custom event** のSpan（**PlaceOrder** など）
  * **error** のSpanや遅いSpan

* Spanを1つクリックし、**Parsed** と **Raw** を切り替えます。
  * **Parsed** — すばやく読めるように厳選されたタグと値です。
  * **Raw** — そのSpanのすべての詳細です。

![RUM user session details](../images/rum-waterfall-place-order.png)

{{< tabs >}}
{{% tab title="質問" %}}

ファネルや集計チャートだけではわからないことで、セッション詳細からわかることは何ですか？

{{% /tab %}}
{{% tab title="回答" %}}

**1つのユーザーセッション** における正確な順序とタイミングです。どのページやイベントが実行されたか、どのリクエストやカスタムイベントが遅かったり失敗したりしたか、どのSpanがバックエンドのTraceに結び付いているかがわかります。さらに、Spanのすべてのフィールドとタグを確認でき、より深い分析や他のチームとの共有に利用できます。

{{% /tab %}}
{{< /tabs >}}

{{% /exercise %}}

RUMセッションがどのように集約され、アプリケーションの正常性とユーザーエクスペリエンスの理解につながるかを見てみましょう！
