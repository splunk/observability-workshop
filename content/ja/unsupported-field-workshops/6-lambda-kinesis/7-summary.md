---
title: まとめ
linkTitle: 7. まとめ
weight: 7
---

## 終了する前に

以下のコマンドを使用して、ラボのリソースをクリーンアップしてください。

{{< tabs >}}
{{% tab title="Remove Functions" %}}

``` bash
sls remove
```

{{% /tab %}}
{{< /tabs >}}

## 結論

ラボの完了、おめでとうございます。自動計装を手動の手順で補完し、Kinesisストリームに格納するRecordを介して `Producer` 関数のコンテキストを `Consumer` 関数に強制的に送信する方法を確認しました。これにより、期待どおりの分散トレースを構築できました。

![7-conclusion-1-architecture](../images/7-conclusion-1-architecture.png)

これで、2つの異なる関数をつなぎ合わせて、トレースを手動で構築できるようになりました。自動計装やサードパーティのシステムがコンテキスト伝播を標準でサポートしていない場合に、これは非常に強力な手法です。
