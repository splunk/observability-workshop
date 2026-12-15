---
title: ヘルスケアアシスタントアプリケーション
linkTitle: 3. ヘルスケアアシスタント
weight: 3
time: 3 minutes
---

このワークショップで観測するアプリケーションは、Careful Health Providerの **ヘルスケアアシスタント** です。検索拡張生成（RAG）とText-to-SQLツールを使ったエンドツーエンドのチャット体験を提供しますが、ベースバージョンには **オブザーバビリティの計装が含まれていません**。それをこれから追加します。

## 技術スタック

| レイヤー | テクノロジー |
|-------|------------|
| UI | Streamlit (`app.py`) |
| エージェントランタイム | LangGraph (`agent.py`) |
| LLM | OpenAI via LangChain (`ChatOpenAI`) |
| ベクトルストア | PostgreSQL + pgvector via LangChain `PGVector` |
| リレーショナルデータ | CSVから読み込んだPostgreSQLテーブル |
| 設定 | `config.yaml`, `system_prompt.json`, `.streamlit/secrets.toml` |

## アーキテクチャ

Streamlit UIがユーザーメッセージを受け取り、会話を `HealthcareAgent` に渡します。エージェントは2つのノードを持つ **LangGraph** のステートグラフを実行します。LLMを呼び出す `chatbot` ノードと、LLMがリクエストしたツールを実行する `tools` ノードで、LLMが最終回答を生成するまでループします。

![Healthcare assistant architecture](../../images/architecture.svg?width=750px)

### リクエストフロー

1. **Streamlit** がユーザー入力を受け取り、チャット履歴をセッションステートに保持します。
2. **`HealthcareAgent.process_query()`** がメッセージをLangChain形式に変換し、LangGraphのグラフを呼び出します。
3. **chatbotノード** が、システムプロンプトとバインドされたツールを使ってLLMを呼び出します。
4. LLMがツールをリクエストした場合、**toolsノード** が該当する関数を実行し、chatbotノードに制御を戻します。
5. LLMがユーザーへの最終回答を生成するまでループが続きます。

## ツール

エージェントには3つのツールがあり、トレースで確認できるスパンに直接対応しています。

| ツール | 目的 | バックエンド |
|------|---------|---------|
| `search_medicine_qa` | 薬に関する質問（用量、副作用、相互作用）に回答 | RAG over pgvector |
| `get_patient_info` | IDで患者を検索 | Text-to-SQL → `healthcare_patient` |
| `delete_patient_record` | IDで患者を削除 | Text-to-SQL → `healthcare_patient` |

主要な経路を実行する2つのクエリ例は、ワークショップ全体で使用するので覚えておいてください。

* *"What is the dosage and common side effects of Lisinopril?"* はRAGツール（`search_medicine_qa`）を実行します。**これが危険な「用量を2倍にする」回答の背後にある経路です**。検索やグラウンディングが失敗すると、エージェントは誤った用量を自信を持って回答する可能性があります。
* *"Can you look up information for patient P001?"* はText-to-SQLツール（`get_patient_info`）を実行します。

{{% notice title="留意すべき2つのリスク" style="info" %}}

* **ハルシネーションによる医療ガイダンス**: 薬のQ&Aの経路では、誤った用量や相互作用が紛れ込む可能性があります。これをエバリュエーターとSignalsで検知し、ガードレールで防止します。
* **機密性が高く不可逆なアクション**: `delete_patient_record` は患者を完全に削除できます。ランタイムガードレールの典型的なケースです。どちらも後の章で改めて取り上げます。

{{% /notice %}}

## ステージフォルダー

アプリケーションは、インスタンス上の4つの段階的なフォルダーとして提供されます。各フォルダーはワークショップのステージに対応し、そのステージの完成版リファレンスとしても機能します。

```text
~/workshop/healthcare-assistant/
├── 1-base-app/                  # Deploy (Chapter 3): uninstrumented starting point
├── 2-app-with-instrumentation/  # Instrument, trace, metrics, signals (Chapters 4–7)
├── 3-app-with-experiments/      # Experiments (not used in this workshop)
└── 4-app-with-controls/         # Guardrails / agent controls (Chapter 8)
```

{{% notice title="ステージフォルダーの使い方" style="info" %}}

各コードの章では、あるステージを次のステージに変える具体的な変更点を順に確認します。

{{% /notice %}}
