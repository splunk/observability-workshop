---
title: 4.1 設定
linkTitle: 4.1 設定
weight: 1
---

このステップでは、`agent.yaml` を編集して `attributes` プロセッサーと `redaction` プロセッサーを追加します。これらのプロセッサーにより、スパン属性に含まれる機密データが、ログに記録されたりエクスポートされたりする前に適切に処理されるようになります。

これまでの演習で、コンソールに表示されたスパン属性の一部に個人情報や機密データが含まれていることに気づいたかもしれません。ここでは、こうした情報を効果的にフィルタリングし、秘匿化するために必要なプロセッサーを設定します。

```text
Attributes:
     -> user.name: Str(George Lucas)
     -> user.phone_number: Str(+1555-867-5309)
     -> user.email: Str(george@deathstar.email)
     -> user.account_password: Str(LOTR>StarWars1-2-3)
     -> user.visa: Str(4111 1111 1111 1111)
     -> user.amex: Str(3782 822463 10005)
     -> user.mastercard: Str(5555 5555 5555 4444)
  {"kind": "exporter", "data_type": "traces", "name": "debug"}
```

{{% exercise %}}

**Agent terminal** ウィンドウに切り替えて、エディターで `agent.yaml` ファイルを開きます。テレメトリデータのセキュリティとプライバシーを強化するために、2つのプロセッサーを追加します。

**1. `attributes` プロセッサーを追加する**: [**Attributes Processor**](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/processor/attributesprocessor) を使用すると、スパン属性（タグ）の値を更新、削除、またはハッシュ化して変更できます。これは、機密情報をエクスポートする前に難読化する場合に特に便利です。

このステップでは、次の処理を行います。

1. `user.phone_number` 属性を静的な値 `("UNKNOWN NUMBER")` に**更新**します。
2. `user.email` 属性を**ハッシュ化**して、元のメールアドレスが公開されないようにします。
3. `user.password` 属性を**削除**して、スパンから完全に取り除きます。

```yaml
  attributes/update:
    actions:                           # Actions
      - key: user.phone_number         # Target key
        action: update                 # Update action
        value: "UNKNOWN NUMBER"        # New value
      - key: user.email                # Target key
        action: hash                   # Hash the email value
      - key: user.password             # Target key
        action: delete                 # Delete the password
  ```

**2. `redaction` プロセッサーを追加する**: [**Redaction Processor**](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/processor/redactionprocessor) は、クレジットカード番号やその他の個人識別情報（PII）など、定義済みのパターンに基づいてスパン属性内の機密データを検出し、秘匿化します。

このステップでは、次のように設定します。

- すべての属性が処理されるように `allow_all_keys: true` を設定します（`false` に設定すると、明示的に許可されたキーのみが保持されます）。

- **Visa** と **MasterCard** のクレジットカード番号を検出して秘匿化するための正規表現を `blocked_values` に定義します。

- `summary: debug` オプションを指定すると、デバッグのために秘匿化処理の詳細情報がログに記録されます。

```yaml
  redaction/redact:
    allow_all_keys: true               # If false, only allowed keys will be retained
    blocked_values:                    # List of regex patterns to block
      - '\b4[0-9]{3}[\s-]?[0-9]{4}[\s-]?[0-9]{4}[\s-]?[0-9]{4}\b'       # Visa
      - '\b5[1-5][0-9]{2}[\s-]?[0-9]{4}[\s-]?[0-9]{4}[\s-]?[0-9]{4}\b'  # MasterCard
    summary: debug                     # Show debug details about redaction
```

**`traces` パイプラインを更新する**: 両方のプロセッサーを `traces` パイプラインに組み込みます。最初はredactionプロセッサーをコメントアウトしておいてください（後の演習で有効にします）。設定は次のようになります。

```yaml
    traces:
      receivers:
      - otlp
      processors:
      - memory_limiter
      - attributes/update              # Update, hash, and remove attributes
      #- redaction/redact               # Redact sensitive fields using regex
      - resourcedetection
      - resource/add_mode
      - batch
      exporters:
      - debug
      - file
      - otlphttp
```

{{% /exercise %}}

<!--
Validate the agent configuration using **[otelbin.io](https://www.otelbin.io/)**. For reference, the `traces:` section of your pipelines will look similar to this:

```mermaid
%%{init:{"fontFamily":"monospace"}}%%
graph LR
    %% Nodes
      REC1(&nbsp;&nbsp;otlp&nbsp;&nbsp;<br>fa:fa-download):::receiver
      PRML(memory_limiter<br>fa:fa-microchip):::processor
      PRRD(resourcedetection<br>fa:fa-microchip):::processor
      PRRS(resource<br>fa:fa-microchip<br>add_mode):::processor
      PRBA(batch<br>fa:fa-microchip):::processor
      PRUP(attributes<br>fa:fa-microchip<br>update):::processor
      EXP1(otlphttp<br>fa:fa-upload):::exporter
      EXP2(&ensp;&ensp;debug&ensp;&ensp;<br>fa:fa-upload):::exporter
      EXP3(file<br>fa:fa-upload):::exporter

    %% Links
    subID1:::sub-traces
    subgraph " "
      subgraph subID1["`**Traces**`"]
      direction LR
      REC1 -- > PRML
      PRML -- > PRUP
      PRUP -- > PRRD
      PRRD -- > PRRS
      PRRS -- > PRBA
      PRBA -- > EXP2
      PRBA -- > EXP3
      PRBA -- > EXP1
      end
    end
classDef receiver,exporter fill:#8b5cf6,stroke:#333,stroke-width:1px,color:#fff;
classDef processor fill:#6366f1,stroke:#333,stroke-width:1px,color:#fff;
classDef con-receive,con-export fill:#45c175,stroke:#333,stroke-width:1px,color:#fff;
classDef sub-traces stroke:#fbbf24,stroke-width:1px, color:#fbbf24,stroke-dasharray: 3 3;
```
-->
