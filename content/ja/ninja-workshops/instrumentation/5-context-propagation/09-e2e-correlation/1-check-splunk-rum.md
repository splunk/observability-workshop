---
title: SplunkでRUMを確認する
weight: 1
time: 10 minutes
 
---

このステップでは、WebアプリケーションからフルフィルメントサービスまでのE2E相関がどのように見えるかを確認します。

## Webアプリケーションからリクエストを生成する

### 新しいWebリクエストを送信する

1. ブラウザでアプリケーション `http://localhost:30080` に移動します
2. Command + Shift + Rでブラウザのセッションを再読み込みします
3. Buy now → Confirm & place orderをクリックします

![rum-ui](../images/rum-ui.png)

{{% notice title="検証" style="green" icon="running" %}}
**traceIDをコピーしてください** - 次のステップでAPM E2E相関を検証するために使用します
{{% /notice %}}

## Splunk RUMで確認する

1. **Digital Experience → Session Search** に移動します
2. セッションを見つけます（environment `workshop-$INSTANCE`）
3. セッションタイムラインをクリックします
4. `purchases` fetchイベントを選択します
5. 以下を確認します
   - レスポンスタイムが表示されていること
   - **Backend Trace** リンクがAPMに遷移すること
   - トレースIDがブラウザの `traceparent` ヘッダーと一致すること

![trace-rum](../images/r-trace-e2e.png)
