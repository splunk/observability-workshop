---
title: 2. タグのキャプチャ - Python
weight: 2
time: 15 minutes
---

トレースにタグを追加して、一部の顧客がアプリケーションで不満な体験をしている理由を特定しましょう。

## 有用なタグの特定

まず、`creditcheckservice` の `credit_check` 関数のコードを確認します（ファイルは `/home/splunk/workshop/tagging/creditcheckservice-py/main.py` にあります）

```` python
@app.route('/check')
def credit_check():
    customerNum = request.args.get('customernum')

    # Get Credit Score
    creditScoreReq = requests.get("http://creditprocessorservice:8899/getScore", params={"customernum": customerNum})
    creditScoreReq.raise_for_status()
    creditScore = int(creditScoreReq.text)

    creditScoreCategory = getCreditCategoryFromScore(creditScore)

    # Run Credit Check
    creditCheckReq = requests.get("http://creditprocessorservice:8899/runCreditCheck", params={"customernum": customerNum, "score": creditScore})
    creditCheckReq.raise_for_status()
    checkResult = str(creditCheckReq.text)

    return checkResult
````

この関数は入力として**顧客番号**を受け取ることがわかります。これはトレースの一部としてキャプチャすると便利です。他に何が役立つでしょうか？

`creditprocessorservice` からこの顧客に対して返される**クレジットスコア**も興味深いかもしれません（ただし、PIIデータをキャプチャしないように注意する必要があります）。また、**クレジットスコアカテゴリ**や**クレジットチェック結果**もキャプチャすると便利です。

これで、調査に役立つ4つのタグをこのサービスからキャプチャすることを特定しました。では、これらをどのようにキャプチャすればよいでしょうか？

## タグのキャプチャ

まず、`creditcheckservice-py/main.py` ファイルの先頭にimport文を追加して、traceモジュールをインポートします

```` python
import requests
from flask import Flask, request
from waitress import serve
from opentelemetry import trace  # <--- ADDED BY WORKSHOP
...
````

次に、現在のスパンへの参照を取得し、属性（タグ）を追加できるようにします

```` python
def credit_check():
    current_span = trace.get_current_span()  # <--- ADDED BY WORKSHOP
    customerNum = request.args.get('customernum')
    current_span.set_attribute("customer.num", customerNum)  # <--- ADDED BY WORKSHOP
...
````

簡単でしたね？さらにキャプチャを追加しましょう。最終的な結果は以下のようになります

```` python
def credit_check():
    current_span = trace.get_current_span()  # <--- ADDED BY WORKSHOP
    customerNum = request.args.get('customernum')
    current_span.set_attribute("customer.num", customerNum)  # <--- ADDED BY WORKSHOP

    # Get Credit Score
    creditScoreReq = requests.get("http://creditprocessorservice:8899/getScore", params={"customernum": customerNum})
    creditScoreReq.raise_for_status()
    creditScore = int(creditScoreReq.text)
    current_span.set_attribute("credit.score", creditScore)  # <--- ADDED BY WORKSHOP

    creditScoreCategory = getCreditCategoryFromScore(creditScore)
    current_span.set_attribute("credit.score.category", creditScoreCategory)  # <--- ADDED BY WORKSHOP

    # Run Credit Check
    creditCheckReq = requests.get("http://creditprocessorservice:8899/runCreditCheck", params={"customernum": customerNum, "score": creditScore})
    creditCheckReq.raise_for_status()
    checkResult = str(creditCheckReq.text)
    current_span.set_attribute("credit.check.result", checkResult)  # <--- ADDED BY WORKSHOP

    return checkResult
````

## サービスの再デプロイ

これらの変更が完了したら、以下のスクリプトを実行して `creditcheckservice` で使用されるDockerイメージを再ビルドし、Kubernetesクラスターに再デプロイします

```` bash
./5-redeploy-creditcheckservice.sh
````

## タグが正常にキャプチャされたことを確認

数分後、**Splunk Observability Cloud** に戻り、最新のトレースの1つを読み込んで、タグが正常にキャプチャされたことを確認します（ヒント：タイムスタンプでソートして最新のトレースを見つけてください）

**![Trace with Attributes](../../images/trace_with_attributes.png)**

お疲れ様でした。OpenTelemetryのスキルがレベルアップし、タグを使用してトレースにコンテキストを追加できるようになりました。

次は、これらのタグを **Splunk Observability Cloud** でどのように活用できるかを見ていきましょう！
