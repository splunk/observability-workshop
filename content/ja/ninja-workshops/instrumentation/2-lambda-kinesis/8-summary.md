---
title: 結論
linkTitle: 8. 結論
weight: 8
---

Lambda Tracingワークショップの完了おめでとうございます！自動計装を手動のステップで補完し、`producer-lambda` 関数のコンテキストをKinesisストリーム内のレコードを介して `consumer-lambda` 関数に送る方法を確認しました。これにより、期待どおりの分散トレースを構築し、Splunk APMで両方の関数間の関係をコンテキストとともに把握できました。

![Lambda application, fully instrumented](../images/13-Architecture_Instrumented.png)

これで、2つの異なる関数を手動でリンクしてトレースを構築できます。これは、自動計装やサードパーティのシステムがコンテキスト伝播を標準でサポートしていない場合や、より関連性の高いトレース分析のためにカスタム属性をトレースに追加したい場合に役立ちます。
