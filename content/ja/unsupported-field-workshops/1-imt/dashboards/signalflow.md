---
title: 3.4 SignalFlow
weight: 4
---

## 1. はじめに

ここでは、Observability Cloudの分析言語であり、Monitoring as Codeを実現するために利用できるSignalFlowについて見てみましょう。

Splunk Infrastructure Monitoringの中心となるのは、Pythonライクな言語で書かれた計算を実行するSignalFlow分析エンジンです。SignalFlowのプログラムは、ストリーミング入力を受け取り、リアルタイムで出力します。SignalFlowには、メトリクス時系列（MTS）を入力として受け取り、計算を実行し、結果のMTSを出力する分析関数が組み込まれています。

- 過去の基準との比較（例: 前週との比較）
- 分布パーセンタイルチャートを使った母集団の概要
- 変化率（またはサービスレベル目標など、比率で表されるその他のメトリクス）が重要な閾値を超えたかどうかの検出
- 相関関係にあるディメンションの発見（例: どのサービスがディスク容量不足のアラートと最も相関しているかの判断）

Infrastructure Monitoringは、Chart Builderユーザーインターフェイスでこれらの計算を作成します。Chart Builderでは、使用する入力MTSと、それらに適用する分析関数を指定できます。また、[SignalFlow API](https://dev.splunk.com/observability/docs/) を使って、SignalFlowのプログラムを直接実行することもできます。

SignalFlowには、メトリクス時系列を入力とし、そのデータポイントに対して計算を行い、計算結果の時系列を出力する分析関数の大規模なライブラリが組み込まれています。

{{% notice title="Info" style="info" %}}
SignalFlowの詳細については、[Analyze incoming data using SignalFlow](https://docs.splunk.com/Observability/infrastructure/analytics/signalflow.html) を参照してください。
{{% /notice %}}

## 2. SignalFlow の表示

チャートビルダーで **View SignalFlow** をクリックします。

![SignalFlow](../../images/view-signalflow.png)

作業していたチャートを構成するSignalFlowのコードが表示されます。UI内でSignalFlowを直接編集できます。ドキュメントには、SignalFlowの関数とメソッドの[全リスト](https://dev.splunk.com/observability/docs/signalflow/function_method_list)が掲載されています。

また、SignalFlowをコピーして、APIやTerraformとやり取りする際に使用し、Monitoring as Codeを実現することもできます。

![Code](../../images/show-signalflow.png)

{{< tabs >}}
{{% tab title="SignalFlow" %}}

```python
A = data('demo.trans.latency', filter=filter('demo_datacenter', 'Paris')).percentile(pct=95).publish(label='A', enable=False)
B = data('demo.trans.latency', filter=filter('demo_datacenter', 'Paris')).percentile(pct=95).timeshift('1w').publish(label='B', enable=False)
C = (A-B).publish(label='C')
```

{{% /tab %}}
{{< /tabs >}}

**View Builder** をクリックすると、Chart **Builder** のUIに戻ります。

![View Builder](../../images/view-builder.png)

この新しいチャートをダッシュボードに保存しましょう！
