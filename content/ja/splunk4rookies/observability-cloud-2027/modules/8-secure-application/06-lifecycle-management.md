---
title: 6. 脆弱性のライフサイクル管理
weight: 6
---

## 脆弱性ステータスのライフサイクル管理

ステークホルダーは、特定された脆弱性を確認し、組織のセキュリティリスクポリシーに照らして評価することもできます。

これにより、企業のリスクマトリクスに基づいて、対応が必要な脆弱性を確定するか、リスクがない、または低いと判断されるものを無視するかを、自信を持って判断できます。

{{% exercise title="脆弱性のステータスを更新する" %}}

1. **APM → Application Security → Runtime Vulnerabilities** に戻ります。
2. 組織のリスクポリシー（リスク評価のガイドラインなど）に照らして脆弱性を確認します。
3. 行のチェックマークを使って、**current status** が 'Detected' の脆弱性を1つ選択します。
4. **Update Status** をクリックし、**Ignored** または **Confirmed** を選択します。
![Runtime Vulnerabilities list with a Detected vulnerability selected and the Update Status menu open](../images/06-lifecycle.webp)

{{% /exercise %}}

> *「これにより、ノイズや評価済みの低リスクの脆弱性と、対応が必要な確定済みの作業項目を区別できます。ステータスの遷移は監査にも対応しています。」*

### コラボレーションのためのフィルタリングとエクスポート

{{% exercise title="健全なライブラリを絞り込んでエクスポートする" %}}

1. **Status** ドロップダウンを開き、**Not Vulnerable** を選択します。
2. 既知のCVEデータがないライブラリを確認します。これは、既知の既存リスクに対して健全であることを意味します。
3. **Export**（または同等の機能）を選択し、エンジニアリングやSecOpsへの模擬的な引き継ぎ用に、共有できるサブセットを作成します。
![Library inventory filtered to Not Vulnerable status with the Export option highlighted](../images/06-export.webp)
{{% /exercise %}}
{{% notice title="注意" style="info" %}}
リスクプロファイルは、新しい脆弱性が発見されるたびに変化します。そのため、アプリケーションスタックの一部のライブラリに現時点で既知の脆弱性がなくても、ステータスが変わる可能性があります。すべてのアクティブなワークロードで、**ゼロデイ脆弱性** を含むこうした変化を追跡するには、リアルタイムのアクティブな検出を導入しておくことが重要です。
{{% /notice %}}

### 学んだこと

- 組織のセキュリティリスク評価マトリクスが、脆弱性キューの負債の管理にどのように影響するか。
- ワークフローを重複させずに、エクスポートでチーム間のコラボレーションを支援する方法。
