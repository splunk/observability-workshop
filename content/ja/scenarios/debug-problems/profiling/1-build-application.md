---
title: サンプルアプリケーションのビルド
linkTitle: 1 サンプルアプリケーションのビルド
weight: 1
time: 10 minutes
---

## はじめに

このワークショップでは、`The Door Game` というJavaベースのアプリケーションを使用します。このアプリケーションはKubernetesでホストされます。

## 前提条件

EC2インスタンスから開始し、以下の状態にするためにいくつかの[初期ステップ](#initial-steps)を実行します

* **Splunk distribution of the OpenTelemetry Collector** をデプロイする
* MySQLデータベースコンテナをデプロイしてデータを投入する
* `doorgame` アプリケーションコンテナをビルドしてデプロイする

## 初期ステップ {#initial-steps}

初期セットアップは、EC2インスタンスのコマンドラインで以下のステップを実行することで完了できます。

環境の名前を入力するよう求められます。`profiling-workshop-yourname`（`yourname` を実際の名前に置き換えてください）を使用してください。

``` bash
cd ~/workshop/profiling
./1-deploy-otel-collector.sh
./2-deploy-mysql.sh
./3-deploy-doorgame.sh
```

## The Door Game をプレイしよう

アプリケーションがデプロイされたので、実際にプレイしてオブザーバビリティデータを生成しましょう。

ブラウザでEC2インスタンスのIPアドレスのポート81にアクセスすると、The Door Gameアプリケーションにアクセスできます。例

```` text
http://52.23.184.60:81
````

The Door Gameのイントロ画面が表示されます

![Door Game Welcome Screen](../images/door_game_initial_screen.png)

`Let's Play` をクリックしてゲームを開始します

![Let's Play](../images/lets_play.png)

`Let's Play` をクリックしてから実際にゲームを開始できるまで、長い時間がかかったことに気づきましたか？

**Splunk Observability Cloud** を使用して、アプリケーションの起動がなぜ遅いのかを調べましょう。
