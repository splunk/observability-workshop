---
title: 概要
weight: 1
---

## Isovalent Enterprise Platform とは

Isovalent Enterprise Platformは、eBPF（Extended Berkeley Packet Filter）テクノロジーを基盤とする3つのコアコンポーネントで構成されています。

### Cilium

#### クラウドネイティブな CNI とネットワークセキュリティ

- Kubernetes向けのeBPFベースのネットワーキングとセキュリティ
- kube-proxyを高パフォーマンスなeBPFデータパスで置き換え
- AWS ENIモードをネイティブにサポート（PodにVPCのIPアドレスが割り当てられる）
- L3〜L7でのネットワークポリシーの適用
- 透過的な暗号化とロードバランシング

### Hubble

#### ネットワークオブザーバビリティ

- CiliumのeBPFによる可視性を基盤として構築
- リアルタイムのネットワークフローモニタリング
- L7プロトコルの可視性（HTTP、DNS、gRPC、Kafka）
- フローのエクスポートと履歴データの保存（Timescape）
- ポート9965でメトリクスを公開

### Tetragon

#### ランタイムセキュリティとオブザーバビリティ

- eBPFベースのランタイムセキュリティ
- プロセス実行のモニタリング
- システムコールのトレーシング
- ファイルアクセスの追跡
- ポート2112でセキュリティイベントのメトリクスを公開

## アーキテクチャ

{{< mermaid >}}
graph TB
    subgraph AWS["Amazon Web Services"]
        subgraph EKS["EKS Cluster"]
            subgraph Node["Worker Node"]
                CA["Cilium Agent:9962"]
                CE["Cilium Envoy:9964"]
                HA["Hubble:9965"]
                TE["Tetragon:2112"]
                OC["OTel Collector"]
            end
            CO["Cilium Operator:9963"]
            HR["Hubble Relay"]
        end
    end
    subgraph Splunk["Splunk Observability Cloud"]
        IM["Infrastructure Monitoring"]
        DB["Dashboards"]
    end
    CA -.->|"Scrape"| OC
    CE -.->|"Scrape"| OC
    HA -.->|"Scrape"| OC
    TE -.->|"Scrape"| OC
    CO -.->|"Scrape"| OC
    OC ==>|"OTLP/HTTP"| IM
    IM --> DB
{{< /mermaid >}}

## 主要コンポーネント

| コンポーネント | サービス名 | ポート | 用途 |
| --------- | ------------ | ---- | ------- |
| Cilium Agent | cilium-agent | `9962` | CNI、ネットワークポリシー、eBPF プログラム |
| Cilium Envoy | cilium-envoy | `9964` | HTTP、gRPC 向けの L7 プロキシ |
| Cilium Operator | cilium-operator | `9963` | クラスター全体の運用 |
| Hubble | hubble-metrics | `9965` | ネットワークフローのメトリクス |
| Tetragon | tetragon | `2112` | ランタイムセキュリティのメトリクス |

## eBPF のメリット

- **高パフォーマンス**: Linuxカーネル内で最小限のオーバーヘッドで動作します
- **安全性**: ベリファイアがプログラムを安全に実行できることを保証します
- **柔軟性**: カーネルモジュールなしで動的に計装できます
- **可視性**: ネットワークとシステムの挙動を深く把握できます

{{% notice title="注意" style="info" %}}
この統合により、従来のCNIプラグインでは不可能なレベルでKubernetesネットワーキングを可視化できます。
{{% /notice %}}
