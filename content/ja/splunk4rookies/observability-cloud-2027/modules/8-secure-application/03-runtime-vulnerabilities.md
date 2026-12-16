---
title: 3. ランタイム脆弱性
weight: 3
---

## 単一のインベントリビューが重要な理由

スタンドアロンの脆弱性スキャナーは、コードリポジトリやコンテナイメージに対する理論上の検出結果を報告することが多く、稼働中のJVM、CLR、サービスに実際にロードされているものは反映していません。チームはエクスポートしたスプレッドシートに頼ってCMDBのエントリと突き合わせることが多いものの、それでも本番環境での露出について重要な洞察が得られません。

Splunk Secure Applicationは、チームがパフォーマンスのトラブルシューティングに使うのと同じAPMコンテキストで、デプロイされたサービスに関連付けて **ランタイムで** 脆弱性を検出することで、この問題を解決します。統合されたリスクインベントリは、*現在のアプリケーションセキュリティリスクの露出状況はどうなっているか？* という問いに答えます。

### 脆弱性へのアクセス

{{% exercise title="Runtime Vulnerabilitiesのリストを開く" %}}

1. **Service map** → **Vulnerabilities Widget** に移動します。
2. **Runtime Vulnerabilities** のラベルをクリックして、脆弱性の詳細リストを開きます。

![Service Map Vulnerabilities widget highlighting the Runtime Vulnerabilities link](../images/03a-runtime-vuln-lbl.webp)

{{% /exercise %}}

### ステークホルダービュー

**`ad`** サービス全体の脆弱性のリストが、次の詳細とともに表示されます。

    - **CVE ID** - 標準的な脆弱性識別子
    - **CVSS Score** - 理論上の脆弱性の深刻度スコア
    - **EPSS Score** - 脅威情報に基づくスコア
    - **Library** - 脆弱なライブラリの識別子
    - **Status** - トリアージの状態（例: Detected、Fixed、Ignored）
    - **Recommended Action** - 特定された脆弱性を解決するための修復オプション
![Runtime Vulnerabilities list showing CVE ID, CVSS Score, EPSS Score, Library, Status, and Recommended action](../images/03b-runtime-vuln-lst.webp)

> [!NOTE]
> このビューでは、次の操作もできます。
>
> - ドロップダウンリストの右にあるボタンをクリックして、すべてのサービスの脆弱性を表示する。
> - CVE ID がわかっている場合は、特定の CVE を検索する。
> - 脆弱性のリストを **CVSS Score** または **EPSS Score** で並べ替えて、深刻度順に CVE を確認する。

### 学んだこと

- サービスレベルのランタイム脆弱性インベントリへのアクセス方法。
- CVE、CVSS、ステータス、Threat Risk Scoreが1つのビューにどのように表示されるか。
- コンテキストを伴うランタイムインベントリが、スタンドアロンのスキャンツールと比べてコンテキストスイッチをどのように減らすか。
