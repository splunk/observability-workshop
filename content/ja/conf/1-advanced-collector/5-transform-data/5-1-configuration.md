---
title: 5.1 設定
linkTitle: 5.1 設定
weight: 1
---

{{% exercise %}}
**`transform` プロセッサーを追加する**: **Gateway terminal** ウィンドウに切り替え、`gateway.yaml` を編集して次の `transform` プロセッサーを追加します。

```yaml
  transform/logs:                      # Processor Type/Name
    log_statements:                    # Log Processing Statements
      - context: resource              # Log Context
        statements:                    # List of attribute keys to keep
          - keep_keys(attributes, ["com.splunk.sourcetype", "host.name", "otelcol.service.mode"])
```

`-context: resource` キーを使用することで、ログの `resourceLog` 属性を対象にしています。

この設定により、関連するリソース属性（`com.splunk.sourcetype`、`host.name`、`otelcol.service.mode`）のみが保持されるため、ログの効率が向上し、不要なメタデータが削減されます。

**ログ重大度マッピング用のコンテキストブロックを追加する**: ログレコードの `severity_text` フィールドと `severity_number` フィールドを適切に設定するために、`log_statements` 内に `log` コンテキストブロックを追加します。この設定では、ログ本文から `level` の値を抽出して `severity_text` にマッピングし、ログレベルに応じた `severity_number` を割り当てます。

```yaml
      - context: log                   # Log Context
        statements:                    # Transform Statements Array
          - set(cache, ParseJSON(body)) where IsMatch(body, "^\\{")  # Parse JSON log body into a cache object
          - flatten(cache, "")                                        # Flatten nested JSON structure
          - merge_maps(attributes, cache, "upsert")                   # Merge cache into attributes, updating existing keys
          - set(severity_text, attributes["level"])                   # Set severity_text from the "level" attribute
          - set(severity_number, 1) where severity_text == "TRACE"    # Map severity_text to severity_number
          - set(severity_number, 5) where severity_text == "DEBUG"
          - set(severity_number, 9) where severity_text == "INFO"
          - set(severity_number, 13) where severity_text == "WARN"
          - set(severity_number, 17) where severity_text == "ERROR"
          - set(severity_number, 21) where severity_text == "FATAL"
```

`merge_maps` 関数は、2つのマップ（辞書）を1つに結合するために使用します。ここでは、`cache` オブジェクト（ログ本文からパースしたJSONデータを含む）を `attributes` マップにマージします。

- **パラメータ**
  - `attributes`: データのマージ先となるマップ。
  - `cache`: パースしたJSONデータを含むマージ元のマップ。
  - `"upsert"`: このモードでは、`attributes` マップにキーがすでに存在する場合、その値が `cache` の値で更新されます。キーが存在しない場合は挿入されます。

このステップは、ログ本文の関連フィールド（`level`、`message` など）がすべて `attributes` マップに追加され、後続の処理やエクスポートで利用できるようになるため、非常に重要です。

**主要な変換のまとめ**は次のとおりです。

- **JSONのパース**: ログ本文から構造化データを抽出します。
- **JSONのフラット化**: ネストされたJSONオブジェクトをフラットな構造に変換します。
- **属性のマージ**: 抽出したデータをログ属性に統合します。
- **Severity Text のマッピング**: ログのlevel属性からseverity_textを割り当てます。
- **Severity Number の割り当て**: 重大度レベルを標準化された数値に変換します。

> [!IMPORTANT]
> `resource` を対象とするコンテキストブロックと `log` を対象とするコンテキストブロックの2つを含む、**単一の** `transform` プロセッサーになっている必要があります。

この設定により、ログの重大度が正しく抽出・標準化され、効率的に処理できるよう構造化されます。

{{% notice title="ヒント" style="primary" icon="lightbulb" %}}
すべてのJSONフィールドをトップレベルの属性にマッピングするこの方法は、**OTTL のテストとデバッグ**の用途に限って使用してください。本番環境ではカーディナリティが高くなります。
{{% /notice %}}

**`logs` パイプラインを更新する**: `logs:` パイプラインに `transform/logs:` プロセッサーを追加し、設定を次のようにします。

```yaml
    logs:                         # Logs pipeline
      receivers:
      - otlp                      # OTLP receiver
      processors:                 # Processors for logs
      - memory_limiter
      - resource/add_mode
      - transform/logs
      - batch
      exporters:
      - debug                     # Debug exporter
      - file/logs
```

{{% /exercise %}}

<!--
Validate the agent configuration using [**https://otelbin.io**](https://otelbin.io/). For reference, the `logs:` section of your pipelines will look similar to this:

```mermaid
%%{init:{"fontFamily":"monospace"}}%%
graph LR
    %% Nodes
      REC1(&nbsp;&nbsp;otlp&nbsp;&nbsp;<br>fa:fa-download):::receiver
      REC2(filelog<br>fa:fa-download<br>quotes):::receiver
      PRO1(memory_limiter<br>fa:fa-microchip):::processor
      PRO2(resourcedetection<br>fa:fa-microchip):::processor
      PRO3(resource<br>fa:fa-microchip<br>add_mode):::processor
      PRO4(transform<br>fa:fa-microchip<br>logs):::processor
      PRO5(batch<br>fa:fa-microchip):::processor
      EXP1(otlphttp<br>fa:fa-upload):::exporter
      EXP2(&ensp;&ensp;debug&ensp;&ensp;<br>fa:fa-upload):::exporter
    %% Links
    subID1:::sub-logs
    subgraph " "
      subgraph subID1[**Logs**]
      direction LR
      REC1 -- > PRO1
      REC2 -- > PRO1
      PRO1 -- > PRO2
      PRO2 -- > PRO3
      PRO3 -- > PRO4
      PRO4 -- > PRO5
      PRO5 -- > EXP2
      PRO5 -- > EXP1
      end
    end
classDef receiver,exporter fill:#8b5cf6,stroke:#333,stroke-width:1px,color:#fff;
classDef processor fill:#6366f1,stroke:#333,stroke-width:1px,color:#fff;
classDef con-receive,con-export fill:#45c175,stroke:#333,stroke-width:1px,color:#fff;
classDef sub-logs stroke:#34d399,stroke-width:1px, color:#34d399,stroke-dasharray: 3 3;
```
-->
