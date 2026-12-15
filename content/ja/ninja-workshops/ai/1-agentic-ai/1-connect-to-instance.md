---
title: EC2 インスタンスへの接続
linkTitle: 1. EC2 インスタンスへの接続
weight: 1
time: 5 minutes
---

## EC2 インスタンスに接続する

各参加者用にAWS/EC2にUbuntu Linuxインスタンスを用意しています。EC2インスタンスには次の手順で接続します。

* Splunk Showのインスタンス情報から `Web SSH` のURLをコピーします。
* そのURLをブラウザーに貼り付けます。
* プロンプトが表示されたら、ユーザー名として `splunk` を入力します。
* パスワードには、Splunk Showの `SSH Password` の値をコピーして使用します。

## インスタンス名の取得

SSHでEC2インスタンスにログインしたら、以下のコマンドでインスタンス名を取得します

```bash
echo $INSTANCE
```

このインスタンス名は参加者ごとに固有のもので、ワークショップの後半でSplunk Observability Cloudにてデータを検索する際に使用しますので、メモしておいてください。
