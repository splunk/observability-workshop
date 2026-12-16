---
title: 5. クリップボードで検証する
weight: 5
---

## クリップボードを使う

系列が古い、周期的である、フィルターされていないといったことに、Chart Builderで初めて気づくべきではありません。**Metrics clipboard** は、すでに選択したメトリクスをプロットし、**エンティティフィルター** を維持したまま、最大で過去8日間のデータを比較できます。これにより、データを視覚的にプレビューできます。

### カバレッジとパフォーマンスのシグナルをプロットする

{{% notice title="演習" style="green" icon="running" %}}

1. checkout Podの **Metrics tabs** に戻ります（モジュール4）。
2. **`container.cpu.usage`** を見つけてチェックし、ページ下部のクリップボードに表示されるようにします。
3. オプションで、**`k8s.container.ready`** とホストの **`cpu.utilization`** を見つけてチェックし、両方がクリップボードに表示されるようにします。
4. オプションで、**`service.request`** メトリクスを見つけてチェックし、クリップボードに表示されるようにします。
![metric-explorer](../images/05-clipboard-nodata.webp)

> [!NOTE]
>出力には（レポートしているインスタンスのコンテキストがあるかどうかによって）、上図のように `service.request` メトリクスに「警告」アイコンが表示されることがあります。これは、そのメトリクスをプロットできないことを示しています。パフォーマンスレポートの設定方法に影響し得る **カバレッジのギャップ** の、もうひとつの兆候です。
{{% /notice %}}

### 時間範囲と非アクティブな系列を使う

{{% notice title="演習" style="green" icon="running" %}}

1. クリップボードのタイムピッカーを **Last 1 day** に設定します。
2. **Show Inactive** をオンにします。
3. `service.request` のプロットを `container.cpu.usage` と比較します。
4. このクリップボードビューの **ブラウザのURL** を作業メモにコピーします。後のモジュールで使用します。
![metric-explorer](../images/05-clipboard-time.webp)

> [!NOTE]
> Last 1 dayのような「Time Range」を選ぶのは、長期間にわたって系列を確認するためです。これは、レポートが停止したメトリクス系列や、断続的にレポートしていたメトリクス系列を検出するのに役立ちます。
> 「Show Inactive」の切り替えは **オプション** で、以前はレポートしていたものの現在はレポートしていないメトリクスについて有効にできます。
{{% /notice %}}

#### 理解度チェック

CPUの測定値を1つだけにするのではなく、**ノード** の `cpu.utilization` と **Pod** の `container.cpu.usage` を追加したいのはなぜでしょうか？

{{< details summary="ここをクリックして回答を表示" >}}
これらはディメンションの異なる別々のMTSです。ホストの `cpu.utilization` はノードの飽和度（ノイジーネイバー）を示し、`container.cpu.usage` はcheckoutコンテナのメトリクスです。
{{< /details >}}

### 学んだこと

- チャートやディテクターを作成する前に、クリップボードを使用してメトリクスデータを検証する方法。
- `service.request`、`container.cpu.usage`、`k8s.container.ready`、ホストの `cpu.utilization` など、複数のメトリクスを1つのクリップボードに配置する方法。
- Last 1 day + Show Inactiveが重要な検証ステップである理由。
- Explorer URLを成果物として使用する方法。
