---
title: 8. リスクと技術的負債の排除
weight: 8
---

## キューの衛生管理が重要な理由

管理されていない脆弱性のバックログは、リスク、ノイズ、古い検出結果、未確認の作業項目を生み出します。

チームは修復に割けるリソースを一部のCVSSの解決に費やすことが多く、その一方で、ロングテールのレガシーライブラリの乱立が技術的負債を蓄積させます。

> *「脆弱性ステータスの遷移と組織全体のライブラリインベントリを適切に管理できれば、圧倒されるほどのリストが、対応可能で追跡できるキューに変わり、トリアージと解決のプロセスにおける負債を排除できます。」*

### 組織レベルのライブラリインベントリ

{{% exercise title="Library Inventoryを確認する" %}}

1. **APM → Application Security → Libraries** に移動します。
![APM Application Security navigation highlighting the Libraries tab](../images/08-lib-inventory-sel.webp)
ここでは、計装済みのすべてのアプリケーション環境にデプロイされた全パッケージの包括的なカタログを確認できます。
2. インベントリのリストは、さまざまなカテゴリで絞り込むこともできます。

- **Library Type** - 環境内で計装されているさまざまなアプリケーション言語が示され、対象を絞ったトリアージと解決のアプローチに役立ちます。
![Library inventory filtered by Library Type](../images/08a-lib-inventory.webp)
- **CVSS Score** - 選択した深刻度に一致するライブラリだけが示されます。
![Library inventory filtered by CVSS Score](../images/08b-lib-inventory.webp)
- **Status** - ステークホルダーがリスク評価とトリアージレベルの対応付けを行うのに役立ちます。
![Library inventory filtered by Status](../images/08c-lib-inventory.webp)
{{% /exercise %}}

### ライブラリレベルのリスクと影響範囲のレビュー

ライブラリを1つ選択して、どのようなコンテキストを確認できるか、このライブラリにほかにいくつの脆弱性が関連しているかを見てみましょう。
![Library details and all vulns](../images/08d-lib-inventory.webp)

この特定のライブラリには、ほかにもかなり多くの脆弱性が関連していることがわかります。これによりこのライブラリのリスクプロファイルは大幅に高まり、すぐに対応が必要になる場合があります。
![Library details with associated vulnerabilities](../images/08e-lib-inventory.webp)

CVSS 3.0のスコアに加えて、CVSS 4.0のスコアリングによる拡張されたコンテキストも確認できます。CVSS 4.0では、Baseメトリクスを、脆弱なシステムの使われ方に固有のThreatメトリクスとEnvironmentalメトリクスの値で補強することで、より細かい粒度で評価できます。これにより、リスク評価により包括的な入力となるスコアが得られます。
![Library details CVSS4](../images/08f-lib-inventory.webp)

これらのサービスがどのホストにデプロイされているかもわかります。重要なホストの情報は、ホットスポットを特定し、影響を受けるすべてのホストの緩和に必要な作業量を見積もり、デプロイされたすべてのインスタンスが確実に更新されるよう進捗を追跡するのに役立ちます。
![Library details and hosts](../images/08g-lib-inventory.webp)

> *「これにより、環境内で何が稼働しているのか、誰がそれを所有しているのか、リスクレベルはどうなのかの全体像がわかります。また、コードベース内にまだ残っていて廃止が必要な可能性のある、レガシーなライブラリや使われていないライブラリを確認するのにも役立つビューです。」*

### 学んだこと

- 組織全体のライブラリインベントリが、単一のCVEを超えてセキュリティの衛生状態をどのように明らかにするか。
