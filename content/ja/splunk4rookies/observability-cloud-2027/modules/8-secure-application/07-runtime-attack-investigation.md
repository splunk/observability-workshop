---
title: 7. 攻撃の調査
weight: 7
---

## ランタイム攻撃が議論を変える理由

定期的なスキャンでわかるのは、ある時点で *何が問題になりうるか* だけです。

Splunkのランタイム攻撃検出は、既知の弱点に対するエクスプロイトの試行を含め、*今何が起きているか* をフォレンジックのコンテキストとともにリアルタイムで示します。攻撃テレメトリを、すでにカタログ化されている脆弱性や影響を受けるサービスの詳細と相関付けることで、すぐに調査と緩和に取りかかれます。これにより、アプリケーションオーナーはSplunk Observability CloudでSOCスタイルの調査を行えます。

> *「定期的なスキャンから、ランタイムを意識した脅威検出へ移行します。」*

### 攻撃の詳細へのアクセス

前のモジュールでは、脆弱性の1つが「到達された（reached）」ことを確認しました。これは、その脆弱性に対してアクティブなエクスプロイトがあったことを意味します。その1つの脅威の詳細を見ることもできますが、このモジュールでは、エンタープライズレベルで脅威の露出を把握するために、すべての攻撃を確認します。

{{% exercise title="Attacksのリストを確認する" %}}

1. **APM → Application Security** で **Attacks** タブを選択します。
![APM Application Security navigation highlighting the Attacks tab](../images/06-attack-nav.webp)

2. 攻撃のリストを確認します。各行について、次の点を確認します。
    - **Attack type** - エクスプロイトの試行の分類
    - **CVE Reached** - 関係しているCVEの弱点の数
    - **Environment & Service** - スタック内のどのエンティティが影響を受けているか
![Attacks list showing attack type, CVEs reached, environment, and affected service](../images/07-attack-view.webp)
{{% /exercise %}}

### 攻撃の詳細を調査する

攻撃の全体的なコンテキストがわかると、緩和や修復の対応を進めやすくなります。どのような種類の攻撃がアクティブなのか、どこで起きているのか、攻撃者がどのような操作を実行したのか、脆弱なエントリーポイントはどこなのかを知ることが重要です。

{{% exercise title="攻撃の詳細を調査する" %}}

1. 攻撃アクティビティを1つ選択して、詳細ビューを開きます。
![Selecting an attack activity from the Attacks list to open its detail view](../images/07-attack-select.webp)

2. フォレンジックのフィールドを確認します。
    - 攻撃された **サービス**、**環境**、**CVE**
    - **イベントのシーケンス** と実行された操作
    - 具体的な **イベント** と **トリガー**
    - **Vulnerable Method** - この脆弱性のリスクがコードのどこに存在するか
![Attack detail view showing the attacked service, environment, CVE, sequence of events, trigger, and vulnerable method](../images/07-attack-details.webp)
{{% /exercise %}}

> [!NOTE]
>
> - これは確認できるコンテキストの一部にすぎません。時間をとって、この詳細ビューに表示されるすべての詳細を確認してください。
> - ほかの Attack Type もクリックして、それぞれで確認できるコンテキストを見てみましょう。攻撃の種類によって、表示される詳細が異なる場合があります。

### コードレベルのフォレンジック

> *「このエクスプロイト中にアクセスされたコードの行を正確に特定することで、アラートから修復までのループを短縮できます。」*

{{% exercise title="スタックトレースを調べる" %}}

1. 攻撃の詳細の右下にある **Stack Trace** 属性までスクロールします。
  ![Stack Trace attribute at the bottom of the attack detail view](../images/07-attack-forensics-sel.webp)
2. スタックトレースを展開します。
3. エクスプロイト中にアクセスされたコードのフレームと行の参照を特定します。
  ![Expanded stack trace showing the frame and line of code accessed during the exploit](../images/07-attack-forensics.webp)
{{% /exercise %}}

### 学んだこと

- Attacksタブが、カタログ化されたCVEに相関付けられたエクスプロイトのアクティビティをどのように示すか。
- 攻撃の詳細が、Observability内でSOCでそのまま使えるフォレンジックのコンテキストをどのように提供するか。
- スタックトレースが、セキュリティアラートと開発者がすぐに取りかかれる修復をどのように橋渡しするか。
