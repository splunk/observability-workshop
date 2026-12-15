---
title: LLM アプリケーションの確認
linkTitle: 8. LLM アプリケーションの確認
weight: 8
time: 15 minutes
---

ワークショップの最後のステップでは、instructモデルとembeddingsモデルを使用するアプリケーションをOpenShiftクラスターにデプロイします。

## LangChain とは？

LLMとやり取りするほとんどのアプリケーションと同様に、このアプリケーションはPythonで書かれています。また、LLMを活用したアプリケーションの開発を簡素化するオープンソースのオーケストレーションフレームワークである [LangChain](https://www.langchain.com/) を使用しています。

## アプリケーション概要

### LLM への接続

アプリケーションはまず、使用する2つのLLMに接続します

* `meta/llama-3.2-1b-instruct`：ユーザーのプロンプトへの応答に使用
* `nvidia/llama-3.2-nv-embedqa-1b-v2`：埋め込みの計算に使用

``` python
# connect to a LLM NIM at the specified endpoint, specifying a specific model
llm = ChatNVIDIA(base_url=INSTRUCT_MODEL_URL, model="meta/llama-3.2-1b-instruct")

# Initialize and connect to a NeMo Retriever Text Embedding NIM (nvidia/llama-3.2-nv-embedqa-1b-v2)
embeddings_model = NVIDIAEmbeddings(model="nvidia/llama-3.2-nv-embedqa-1b-v2",
                                   base_url=EMBEDDINGS_MODEL_URL)
```

> なぜ2つのモデルがあるのでしょうか？以下のたとえが参考になります
>
> * Embedding モデルは「図書館員」です（適切な本を見つける手助けをします）
> * Instruct モデルは「作家」です（本を読み、答えを書きます）

### プロンプトテンプレートの定義

アプリケーションは次に、`meta/llama-3.2-1b-instruct` LLMとのやり取りで使用するプロンプトテンプレートを定義します

``` python
prompt = ChatPromptTemplate.from_messages([
    ("system",
        "You are a helpful and friendly AI!"
        "Your responses should be concise and no longer than two sentences."
        "Do not hallucinate. Say you don't know if you don't have this information."
        "Answer the question using only the context"
        "\n\nQuestion: {question}\n\nContext: {context}"
    ),
    ("user", "{question}")
])
```

> LLM に対して、答えがわからない場合はわからないと言うように明示的に指示していることに注目してください。これはハルシネーションを最小限に抑えるのに役立ちます。また、LLM が質問に答えるために使用できるコンテキストを提供するためのプレースホルダーもあります。

### ベクトルデータベースへの接続

アプリケーションは次に、NVIDIAのデータシートドキュメントが事前に格納されたベクトルデータベースに接続します

``` python
    weaviate_client = weaviate.connect_to_custom(
        http_host=os.getenv('WEAVIATE_HTTP_HOST'),
        http_port=os.getenv('WEAVIATE_HTTP_PORT'),
        http_secure=False,
        grpc_host=os.getenv('WEAVIATE_GRPC_HOST'),
        grpc_port=os.getenv('WEAVIATE_GRPC_PORT'),
        grpc_secure=False
    )

    vector_store = WeaviateVectorStore(
        client=weaviate_client,
        embedding=embeddings_model,
        index_name="CustomDocs",
        text_key="page_content"
    )
```

### チェーンの定義

アプリケーションは **LCEL（LangChain Expression Language）** を使用してチェーンを定義します。`|`（パイプ）記号はアセンブリラインのように機能し、あるステップの出力が次のステップの入力になります。

``` python
    chain = (
        {
            "context": vector_store.as_retriever(),
            "question": RunnablePassthrough()
        }
        | prompt
        | llm
        | StrOutputParser()
    )
```

これをステップごとに分解してみましょう

* **ステップ1：入力マップ {…}**：プロンプトの材料を準備しています。
  * context：ベクトルストアをリトリーバーに変換します。これはユーザーの質問に基づいて、NVIDIAデータシートから最も関連性の高いスニペットを見つける検索エンジンのように機能します。
  * question：RunnablePassthrough() を使用して、ユーザーの元の質問がそのままプロンプトに渡されるようにします。
  * **注意**：これらのキー（contextとquestion）は、先ほど定義したプロンプトテンプレートの {context} と {question} プレースホルダーに直接対応しています。
* **ステップ2：prompt**：これは指示書です。contextとquestionを受け取り、プロンプトテンプレートを使用してフォーマットします（例：「コンテキストのみを使用して質問に答えてください...」）。
* **ステップ3：llm**：これは「エンジン」です（GPT-4のようなもの）。フォーマットされたプロンプトを読み取り、レスポンスを生成します。
* **ステップ4：StrOutputParser()**：デフォルトでは、AIモデルは複雑なオブジェクトを返します。この「クリーナー」により、シンプルで読みやすいテキスト文字列が返されるようになります。

### チェーンの実行

最後に、アプリケーションはエンドユーザーの質問を入力として渡してチェーンを実行します

``` python
    response = chain.invoke(question)
```

これが「スタート」ボタンです。エンドユーザーの質問をパイプラインの最初に投入すると、リトリーバー、プロンプト、LLMを経由して、最終的に答えが出力されます。
