---
title: 1.2 ホストメトリクスの検証
linkTitle: 1.2 ホストメトリクスの検証
weight: 2
time: 2 minutes
---

{{% exercise title="ワークショップのメトリクスパイプラインをローカルで検証する" %}}

**Collector terminal** には、起動後に次のようなメトリクスのブロックが表示されます。

```text
Descriptor:
     -> Name: system.cpu.time
NumberDataPoints: ...
```

スクロールして見えなくなっている場合は、**Command terminal** で次のコマンドを実行します。

```bash
jq -r '
  .resourceMetrics[].scopeMetrics[].metrics[]
  | select(.name == "system.cpu.time")
  | .name
' agent-metrics.out | sort -u
```

期待される出力は次のとおりです。

```text
system.cpu.time
```

クラウドへのエクスポートを有効にした場合は、ステップ1.5でSplunk Observability Cloud上のホストメトリクスを確認します。

{{% /exercise %}}
