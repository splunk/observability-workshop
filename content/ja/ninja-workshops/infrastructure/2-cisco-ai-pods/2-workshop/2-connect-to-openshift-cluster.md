---
title: OpenShift クラスターへの接続
linkTitle: 2. OpenShift クラスターへの接続
weight: 2
time: 5 minutes
---

## EC2 インスタンスへの接続

各参加者用にAWS/EC2上にUbuntu Linuxインスタンスを用意しています。EC2インスタンスに接続するには、以下の手順を実行します。

* Splunk Showのインスタンス情報から `Web SSH` のURLをコピーします。
* そのURLをブラウザに貼り付けます。
* プロンプトが表示されたら、ユーザー名に `splunk` を入力します。
* パスワードには、Splunk Showの `SSH Password` の値をコピーして使用します。

## ワークショップ参加者番号の設定

講師が各参加者に1から30までの番号を割り当てます。
この番号を環境変数に保存してください。ワークショップ全体を通して使用するため、番号を覚えておいてください。

``` bash
export PARTICIPANT_NUMBER=<your participant number>
```

## OpenShift CLI のインストール

OpenShiftクラスターにアクセスするために、OpenShift CLIをインストールする必要があります。

以下のコマンドを使用して、OpenShift CLIバイナリをEC2インスタンスに直接ダウンロードします。

````
curl -L -O https://mirror.openshift.com/pub/openshift-v4/x86_64/clients/ocp/stable/openshift-client-linux.tar.gz
````

コンテンツを展開します。

````
tar -xvzf openshift-client-linux.tar.gz
````

生成されたファイル（`oc` と `kubectl`）を、パスに含まれている場所に移動します。例えば以下のようにします。

``` bash
sudo mv oc /usr/local/bin/oc
sudo mv kubectl /usr/local/bin/kubectl
```

## OpenShift クラスターへの接続

Kube configファイルがsplunkユーザーによって変更可能であることを確認します。

``` bash
chmod 600 /home/splunk/.kube/config
```

ワークショップ主催者から提供されたクラスター API URLとパスワードを使用して、OpenShiftクラスターにログインします。

``` bash
oc login https://api.<cluster-domain>:443 -u participant$PARTICIPANT_NUMBER -p '<password>'
```

OpenShiftクラスターに接続されていることを確認します。

{{< tabs >}}
{{% tab title="スクリプト" %}}

``` bash
oc whoami --show-server
```

{{% /tab %}}
{{% tab title="出力例" %}}

``` bash
https://api.***.openshiftapps.com:443
```

{{% /tab %}}
{{< /tabs >}}
