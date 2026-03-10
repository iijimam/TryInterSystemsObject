# InterSystems Objectの体験

このリポジトリは、[InterSystems Objectの使い方(2日間)](https://www.intersystems.com/jp/intersystems-object/) の内容を半日～1日でざっくり体験するダイジェスト版用環境です。

>[InterSystems Objectの使い方(2日間)](https://www.intersystems.com/jp/intersystems-object/)について
>
>このコースは、オブジェクト指向によるデータ設計と、その操作方法を体系的に学びます。
>
>また、クラス設計の考え方を理解しながら、SQLを活用した実装方法も習得いただきます。
>
>本コースを通して、以下の内容をご理解いただけます：
>- クラスタイプの違いを理解し、適切に使い分けられる
>- 継承を活用した共通／差分管理ができる
>- 参照・コレクション・リレーションシップを目的に応じて設計できる
>- インデックスの基本的な定義方法を理解できる

- [InterSystems Objectの体験](#intersystems-objectの体験)
  - [事前準備](#事前準備)
    - [1. インストールが必要なもの](#1-インストールが必要なもの)
    - [2. コンテナの準備](#2-コンテナの準備)
  - [1. ObjectScriptでのオブジェクト基本操作](#1-objectscriptでのオブジェクト基本操作)
    - [1-1. ObjectScriptでプログラミング体験](#1-1-objectscriptでプログラミング体験)
      - [1. クラスメソッドの作成](#1-クラスメソッドの作成)
      - [2. クラスメソッドの実行](#2-クラスメソッドの実行)
        - [補足：エラーの確認](#補足エラーの確認)
    - [1-2. 永続クラスを作る](#1-2-永続クラスを作る)
    - [1-3. 永続オブジェクトを作る](#1-3-永続オブジェクトを作る)
    - [1-4. テーブルで確認する](#1-4-テーブルで確認する)
    - [1-5. インスタンスメソッドの作成と実行](#1-5-インスタンスメソッドの作成と実行)
    - [補足：1-6. 並列実行のテスト](#補足1-6-並列実行のテスト)
    - [補足：1-7. トランザクションの確認](#補足1-7-トランザクションの確認)
  - [2. オブジェクト指向でデザインしたクラスの操作](#2-オブジェクト指向でデザインしたクラスの操作)
    - [2-1. 演習テーマの確認](#2-1-演習テーマの確認)
    - [2-2. 継承](#2-2-継承)
      - [補足：依存関係のコンパイル](#補足依存関係のコンパイル)
      - [補足：NoExtent を使う](#補足noextent-を使う)
    - [2-3. オブジェクト参照](#2-3-オブジェクト参照)
    - [2-4. オブジェクト参照：埋め込み（Serial）クラス](#2-4-オブジェクト参照埋め込みserialクラス)
    - [2-5. コレクション](#2-5-コレクション)
    - [2-6. リレーションシップ（親子）](#2-6-リレーションシップ親子)
    - [2-7. リレーションシップ（1対多）](#2-7-リレーションシップ1対多)
      - [補足：リレーションシップの矢印構文](#補足リレーションシップの矢印構文)
    - [2-8. インデックス](#2-8-インデックス)

<div style="page-break-before: always;"></div>

## 事前準備

### 1. インストールが必要なもの
演習環境ではコンテナを利用し、IDEにVSCodeを利用しますので以下のインストールをお願いします。

- Docker
- docker compose
- VSCode

### 2. コンテナの準備

> 使用するIRISのイメージは [コンテナレジストリ](https://containers.intersystems.com/contents/containers) で公開しています。

事前にイメージを pull する場合は以下コマンドで実行してください。

```
docker pull containers.intersystems.com/intersystems/irishealth-community:latest-preview
```

コンテナのビルドはリポジトリクローン後（またはZipをダウンロードして展開後）のディレクトリに移動してから以下実行してください。
```
docker compose build
```

**作成するコンテナは、[永続的な%SYS](https://docs.intersystems.com/irisforhealthlatestj/csp/docbook/Doc.View.cls?KEY=AFL_containers#AFL_containers_durable)を使用していないためインスタンス固有データは保存されない点ご注意ください。**

> [永続的な%SYS](https://docs.intersystems.com/irisforhealthlatestj/csp/docbook/Doc.View.cls?KEY=AFL_containers#AFL_containers_durable) を使用する場合は、コンテナ操作には、[docker-compose-Durable%SYS.yml](/docker-compose-Durable%25SYS.yml) をご利用ください。使用する場合は、**コンテナビルド前に [setup.sh](./setup.sh)を実行し、使用するディレクトリを作成してください。**

コンテナの開始は以下実行してください。
```
docker compose up -d
```

コンテナにログインするには以下実行します。
```
docker exec -it irisobject bash
```

<div style="page-break-before: always;"></div>

コンテナ内のIRISにログイン（この後ターミナルと呼びます）するには、以下コマンドを使用します。
```
iris session iris
```

IRISのターミナルからコンテナに戻るには、`HALT`コマンドを使用します。

```
USER> halt
```
コンテナからホストに戻るには、`exit` を使用します。

```
irisowner@a13d3a816716:/opt/src$ exit
```

コンテナの停止は以下実行してください。
```
docker compose stop
```

コンテナ開始は以下実行してください。
```
docker compose start
```

コンテナの解放は以下実行してください。
```
docker compose down
```

<div style="page-break-before: always;"></div>

## 1. ObjectScriptでのオブジェクト基本操作

メソッドのコンテナとなるクラス、永続化機能を持つクラスを作成しながら、ObjectScriptの基本操作、オブジェクト操作の基本を学習します。

### 1-1. ObjectScriptでプログラミング体験

サンプル定義

- [Samples/Simple/Demo.cls](./Samples/Simple/Demo.cls)
- [Samples/Simple/Human.cls](./Samples/Simple/Human.cls)

#### 1. クラスメソッドの作成

メソッドのコンテナとなるクラスを作成します。演習では、「何も継承しないクラス」で定義します。

VSCodeのワークスペースに**パッケージ名と同じ名前のフォルダを作成してから**ファイルを作成してください。

パッケージ名|クラス名|メソッド名|第1引数の内容とタイプ|第2引数の内容とタイプ|戻り値
--|--|--|--|--|--
Simple|Demo|HelloWorld|人の名前を指定できるように文字列（%String）の引数nameを定義します。|第1引数の逆さ文字を設定する参照渡しの引数nameReverseを定義します（%Stringをタイプに指定します）。|第1引数に入力された名前に文字列結合で挨拶を追加した文字列（%String）を返します。

![](./assets/1-Simple.Demo.jpg)


<div style="page-break-before: always;"></div>

ここまでの定義は以下の通りです。

```objectscript
Class Simple.Demo
{
}
```
VSCode の入力候補から ClassMethod を選択します。

![](./assets/1-HelloWorld.jpg)

以下の内容をObjectScriptで作成してください。

1. `Write`文を利用して `"Hello World!"` と改行を出力します（💡ヒント：Write文で改行を出力するには `!` を使用します）。
2. 参照渡しの第2引数(nameReverse)に、第1引数（name）の逆さ文字を設定します（💡ヒント：`$REVERSE()`を使用します）。 
3. 戻り値用に変数を任意で用意し、第1引数（name）と任意文字列を文字列結合します（💡ヒント：文字列結合は `_` を使用します）。
4. 戻りを `return` で戻したら完成です。最後に `Ctrl+s` でクラス定義を保存します。

ここまでのサンプルは [Samples/Simple/Demo.cls](./Samples/Simple/Demo.cls)にあります。

>IRIS サーバ側にコードが保存＋コンパイルされます。コンパイルが成功すると出力（Output）ウィンドウに以下のコンパイル結果が表示されます。
>```
>03/07/2026 18:17:46 に修飾子 'cuk' でコンパイルを開始しました。
>クラスのコンパイル中 Simple.Demo
>ルーチンのコンパイル中 Simple.Demo.1
>コンパイルが正常に終了しました (所要時間: 0.022秒)。
>```

<div style="page-break-before: always;"></div>

#### 2. クラスメソッドの実行

IRISターミナルを開き、クラス定義を保存したネームスペースにいることを確認し、メソッドを実行します。

```
docker exec -it irisobject bash
iris session iris
```

> ネームスペースを移動する場合は、`zn "xxx"` または、`set $NAMESPACE="xxx"` で移動します。

メソッドの実行文をコピーします。

>メソッド名の直前の行にある `Copy Invocation` クリックすると実行文をコピーできます。

![](./assets/1-Run-HelloWorld.jpg)

戻り値を任意の変数に設定したいので、ターミナルでは、`SET`コマンドの引数に以下のように記載します。

```
set modori=##class(Simple.Demo).HelloWorld("山田",.nameR)
```

実行結果を確認するため、使用した変数を`WRITE`コマンドで参照します。

<div style="page-break-before: always;"></div>

##### 補足：エラーの確認

確認が終了したら、一旦プロセスにあるローカル変数を `kill` コマンドで消去します（引数は不要です）。

```
kill
```

次は、メソッドの引数無しの状態で実行します。

```
set modori=##class(Simple.Demo).HelloWorld()
```

今回の実行では、エラーが出ていることを確認できます。

実行例文:
```
USER>set modori=##class(Simple.Demo).HelloWorld()
Hello world!

    set nameReverse=$reverse(name)
    ^
<UNDEFINED>HelloWorld+2^Simple.Demo.1 *name
USER 2e1>
```

`<UNDEFINDED>` の後ろから、`Simple.Demo.1`までがエラーメッセージなので、コピーし、以下参考ページ、または図解沿ってエラー箇所を確認しましょう。

参考ページ：[VSCode：エラー発生行に移動する方法](https://jp.community.intersystems.com/node/549021)

![](./assets/1-OpenErrorLocation.jpg)

なお、現在のターミナルプロンプトを参照すると、`USER 2e1>`のような表記になっています。

これは、プログラム実行中でエラーが発生したため、その位置で停止した場合に表示されるプロンプトです。このプロンプトの間、プライベート変数などを確認することができます。

元のプロンプトに戻す場合は、`quit`を入力します。

```
USER 2e1>quit

USER>
```

>ご参考：[VSCode を使ってみよう！：5.デバッグを実行してみる](https://jp.community.intersystems.com/node/482976#5)

<div style="page-break-before: always;"></div>

### 1-2. 永続クラスを作る

定義方法は1つ前のメソッドのコンテナと同様ですが、永続性のあるクラス定義を作成します。

以下のクラス定義を作成します。

パッケージ名|クラス名|継承クラス
--|--|--
Simple|Human|%Persistent

定義後、以下のプロパティを定義してください。

プロパティ名|データタイプ
--|--
Name|%String
Phone|%String
Prefecture|%String

`Class`定義文の中括弧 {} 内で`Property`定義文を追加します。記述を開始すると、以下のように候補が表示されます。

![](./assets/1-Property.jpg)

完成形サンプルは、[Samples/Simple/Human.cls](./Samples/Simple/Human.cls) にあります。

作成が完了したら、`Ctrl+s` で保存します。

`Simple.Demo`クラスのコンパイル同様に、出力ウィンドウにコンパイル結果が表示されるので、エラーがないことを確認します。

<div style="page-break-before: always;"></div>

### 1-3. 永続オブジェクトを作る

ターミナルで作成した`Simple.Human`のインスタンスを生成し、プロパティに値を設定した後、永続化します。

1) インスタンス生成

    ```
    set h=##class(Simple.Human).%New()
    ```

2) プロパティに値を設定

    ```
    set h.Name="サンプル太郎"
    set h.Phone="03-5321-6200"
    set h.Prefecture="東京都"
    ```

3) この時点で作成したインスタンスの`ID`が返るか確認します。

    ```
    write h.%Id()
    ```
    保存前のため、`ID`が返らないことを確認します。

4) インスタンスを永続化します。成功した場合、戻り値は`1`を返します（それ以外はエラーです）。

    ```
    set status=h.%Save()
    write status
    ```

    `1`が返った場合は、`%Id()`の結果、`ID`が割り当てられていることを確認してください。

5) インスタンスを解放します。
    ```
    kill h
    ```

ここまでで、インスタンス生成から保存、インスタンス解放までの流れは完了です。

<div style="page-break-before: always;"></div>

次は、保存済オブジェクトをオープンしてみます。

`4)`の流れで確認した`ID`を利用して、以下のようにオープン後、`ZWRITE`コマンドでインスタンスに設定されているプロパティを確認します。

実行例
```
set h=##class(Simple.Human).%OpenId(1)
zwrite h
```

`ZWRITE`コマンドは、変数に設定されている情報を画面に一覧してくれるコマンドです。

実行例
```
USER>zwrite h
h=2@Simple.Human  ; <OREF,refs=1>
+----------------- general information ---------------
|      oref value: 2
|      class name: Simple.Human
|           %%OID: $lb("1","Simple.Human")
| reference count: 1
+----------------- attribute values ------------------
|       %Concurrency = 1  <Set>
|               Name = "サンプル太郎"
|              Phone = "03-5321-6200"
|         Prefecture = "東京都"
|            Version = ""
+-----------------------------------------------------
```

続いて、存在しない`ID`で`Simple.Human`をオープンしてみます。

実行前にターミナル内のローカル変数を全消去するため、`kill` コマンドを引数無しで実行します（`write` コマンドを引数無しで実行するとローカル変数が
存在しないことを確認できます）。

```
USER>kill

USER>set h2=##class(Simple.Human).%OpenId(100)

USER>write h2

USER>write

%objlasterror="0 Simple.Human100|USERs!e^%LoadData+19^Simple.Human.1^1$e^%Open+18^%Library.Persistent.1^1%e^%OpenId+1^%Library.Persistent.1^1e^^^0"
h2=""
USER>
```

上記結果から存在しない`ID`を指定するとオープンができていないこと（変数`h2`は作成されていない）、`%objlasterror` 変数ができていることがわかります。

`%objlasterror` 変数の中身を確認します。

`$SYSTEM`特殊変数で呼び出せるシステムオブジェクト（`%SYSTEM`パッケージ以下クラス）を利用します。

```
USER>do $SYSTEM.OBJ.DisplayError()

エラー #5809: ロードするオブジェクトが見つかりません。 クラス 'Simple.Human', ID '100'
USER>
```

`%objlasterror`はオブジェクトの操作で何らかのエラーが発生したときに自動的に設定されます（中身のクリアは自動で行われません）。

オープンできなかったことを調査したい場合、`%OpenId()`の第3引数を利用します（ステータスを参照渡しで受け取ることができます）。

ステータスは内部文字列で設定されるため、`WRITE`コマンドで中身を参照してもよくわからない状態です。

ステータスの確認には、システムオブジェクトの [`Status`クラスにあるGetErrorText()メソッド](https://docs.intersystems.com/irisforhealthlatest/csp/documatic/%25CSP.Documatic.cls?LIBRARY=%25SYS&CLASSNAME=%25SYSTEM.Status#METHOD_GetErrorText)を利用すると便利です。

> ご参考：[ObjectScript CookBock：%Statusのエラーが戻ってきたら](https://github.com/Intersystems-jp/ObjectScriptCookBook/blob/master/CookBook.md#status%E3%81%AE%E3%82%A8%E3%83%A9%E3%83%BC%E3%81%8C%E6%88%BB%E3%81%A3%E3%81%A6%E3%81%8D%E3%81%9F%E3%82%89)

```
USER>set h2=##class(Simple.Human).%OpenId(100,,.status)

USER>write status
0 Simple.Human100|USERs!e^%LoadData+19^Simple.Human.1^1$e^%Open+18^%Library.Persistent.1^1%e^%OpenId+1^%Library.Persistent.1^1e^^^0
USER>write $SYSTEM.Status.GetErrorText(status)
エラー #5809: ロードするオブジェクトが見つかりません。 クラス 'Simple.Human', ID '100'
USER>
```
確認ができたらインスタンスを`KILL`コマンドで解放します。

<div style="page-break-before: always;"></div>

### 1-4. テーブルで確認する

前の流れで作成した永続オブジェクトは、`Simple.Human`テーブルの`1レコード`として投影されていることを確認してみましょう。

VSCodeの画面左下の接続文字列をクリックし、画面中央上部に表示されるメニ ューから `Open Management Portal` を選択し管理ポータルを開きます。

**システムエクスプローラ→SQL**

![](./assets/1-MPOpen.jpg)

<div style="page-break-before: always;"></div>

>ご参考：SQL画面でネームスペースを切り替える場合
> ![](./assets/1-MP-NSSwitch.jpg)


<div style="page-break-before: always;"></div>

パッケージ名：`Simple`、テーブル名：`Human`を選択し「クエリ実行」タブにテーブル名をドラッグ＆ドロップすると簡単にクエリ実行文（SELECT）を作成できます。

![](./assets/1-MP-OpenTable.jpg)

永続オブジェクトがテーブルとして投影され、SQL文によりデータを確認することができました。

> このテーブルに対して、SELECT同様、更新文も実行できます。

<div style="page-break-before: always;"></div>

### 1-5. インスタンスメソッドの作成と実行

`Simple.Human`にインスタンスメソッド`Print()`を作成し、すべてのプロパティの値を出力するようにします。

インスタンスメソッドは、`Method`定義で作成します。

![](./assets/1-CreateMethod.jpg)

定義例は以下の通りです。

```
Method Print()
{
    write ..Name,!
    write ..Phone,!
    write ..Prefecture,!
}
```
作成が完了したら、`Ctrl+s`で保存します。

保存時、以下のボタンが表示されたら `Overwrite on Server` をクリックしてください。

![](./assets/1-SaveExistingCode.jpg)

ターミナルでインスタンスをオープンし、`Print()`メソッドを実行します。

```
USER>set h=##class(Simple.Human).%OpenId(1)

USER>do h.Print()
サンプル太郎
03-5321-6200
東京都

USER>
```
確認が終了したら、変数を`KILL`コマンドで消去します。

<div style="page-break-before: always;"></div>

### 補足：1-6. 並列実行のテスト

ターミナルを2枚起動して、オブジェクト操作の同時実行処理を確認します。

>💡メモ：**管理ポータル → システムオペレーション → ロック → ロックの管理**画面でロック中のリソース情報が確認できます。

1. ターミナルを起動し、`Human`オブジェクトを同時実行制御番号の指定無しにオープンします。

    ```
    set human = ##class(Simple.Human).%OpenId(1) // 引数の ID は任意番号を指定します。
    ```

2. 2 枚目のターミナルを起動して、1番と同じ`ID`の`Human`オブジェクトを、排他アクセスを行う`4番`を指定して、オープンします。
   
    コンテナログイン後、ターミナルを開く方法は以下の通りです。
    ```
    docker exec -it irisobject bash
    iris session iris
    ```

    ```
    set human = ##class(Simple.Human).%OpenId(1,4,.st)
    ```
    >💡メモ： `%OpenId()`の第3引数には、ステータスが受け取れるように参照渡しで指定できます。

3. 1枚目のターミナルでプロパティの値を変更し保存します。

    ```
    USER>set human.Name="和田"

    USER>set st=human.%Save()

    USER>write $system.Status.GetErrorText(st)
    エラー #5803: インスタンス 'Simple.Human' の排他ロックの取得ができません 
    ```

    >💡メモ：この時管理ポータルのロック管理画面を参照すると、ロック取得待ちの状況を確認できます。

<div style="page-break-before: always;"></div>

4. 2枚目のターミナルでプロパティの値を変更し保存します。

    ```
    USER>set human.Phone="000-000-1111"

    USER>set st=human.%Save()

    USER>write st
    1
    ```

5. 1枚目のターミナルで、オープンしていた`Human`オブジェクトを解放します。解放後、再度同じオブジェクトに対して排他アクセスを行う目的で`4番`を使用してオープンします。

    ```
    USER>kill

    USER>set human=##class(Simple.Human).%OpenId(1,4,.st)

    USER>write $system.Status.GetErrorText(st)
    エラー #5803: インスタンス 'Simple.Human' の排他ロックの取得ができません 
    ```

6. 2枚目のターミナルでHumanオブジェクトを解放します。

    ```
    USER>kill human
    ```
7. 1 枚目のターミナルで、再度同じ`Human`オブジェクトを共通モードの同時実行制御番号`3番`でオープンします。

    ```
    set human = ##class(Simple.Human).%OpenId(1,3,.st)
    ```

8. 2枚目のターミナルで、1枚目のターミナルと同じ`Human`オブジェクトを排他モードの`4番`でオープンします。（失敗します。）

    ```
    USER>set human=##class(Simple.Human).%OpenId(1,4,.st)

    USER>write $SYSTEM.Status.GetErrorText(st)
    エラー #5803: インスタンス 'Simple.Human' の排他ロックの取得ができません 
    ```

    <div style="page-break-before: always;"></div>

    続いて、共有モードの`3番`で再度オープンします（成功します）。

    ```
    USER>set human=##class(Simple.Human).%OpenId(1,3,.st)

    USER>write st
    1
    ```

9.  両ターミナルで、オープンしていた`Human`オブジェクトを全部消去します。

10. 楽観的並行処理を試すため、`Simple.Human`クラスに以下プロパティとパラメータを追加します。

    ```
    Parameter VERSIONPROPERTY = "Version";
    Property Version As %Integer;
    ```

11. 両方のターミナルで同時処理番号を指定せず`Human`オブジェクトをオープンします。

12. 1枚目のターミナルでプロパティを更新し保存します。

    ```
    USER>write human.Version //Versionプロパティの値を確認

    USER>set human.Name="テスト"

    USER>set st=human.%Save()

    USER>write human.Version  //Versionプロパティの値を確認
    1  
    ```

13. 2枚目のターミナルでもプロパティを修正し、保存します。保存が失敗することを確認します。

    ```
    USER>set human.Name="鈴木"

    USER>set st=human.%Save()

    USER>write st
    0 ½¨Simple.Human:1 %SaveData+22^Simple.Human.1USER{!e^%SaveData+22^Simple.Human.1^5.e^%SerializeObject+6^%Library.Persistent.1^2#e^%Save+4^%Library.Persistent.1^2e^^^0
    USER>write $SYSTEM.Status.GetErrorText(st)
    エラー #5800: 更新時に同時性検証に失敗しました: オブジェクトバージョンが 'Simple.Human:1' と同一ではありません
    USER>
    ```

<div style="page-break-before: always;"></div>

14. つづいて、SQL文による更新を確認するため、管理ポータルのSQL実行画面を開き、以下実行します。

    ```sql
    update Simple.Human set Phone='444-222-1111' where ID=1
    ```
    更新を実行した後で以下、SELECT文を実行し`Version`カラムの値を確認してください。
    ```sql
    select Version from Simple.Human where ID=1
    ```

15. 2 枚目に開いたターミナルで再度プロパティ値を変更し保存します。保存が失敗することを確認してください。

    ```
    USER>set human.Phone="555-222-1111"

    USER>set st=human.%Save()

    USER>write st
    0 ½¨Simple.Human:1 %SaveData+22^Simple.Human.1USER{!e^%SaveData+22^Simple.Human.1^5.e^%SerializeObject+6^%Library.Persistent.1^2#e^%Save+4^%Library.Persistent.1^2e^^^0
    USER>write $SYSTEM.Status.GetErrorText(st)
    エラー #5800: 更新時に同時性検証に失敗しました: オブジェクトバージョンが 'Simple.Human:1' と同一ではありません
    USER>
    ```

16. 確認後、`Human`オブジェクトをリロードし、再度プロパティ値を変更し保存します。今度は成功します。

    ```
    USER>do human.%Reload()

    USER>set human.Phone="555-222-1111"

    USER>set st=human.%Save()

    USER>write st
    1
    ```

確認が完了したら、両ターミナルで引数無しの`KILL`コマンドを実行します（使用していたローカル変数を全消去します）。

<div style="page-break-before: always;"></div>

### 補足：1-7. トランザクションの確認

ObjectScriptのトランザクションコマンドの動作について確認します。また、トランザクション開始中にオブジェクトの更新と解放が行われたときのリソースのロック状態を確認します。

この演習ではターミナルを2枚利用してそれぞれの環境で同じオブジェクトにアクセスし、テストします。

また、管理ポータルのロック管理画面を使用します。

**管理ポータル→システムオペレーション→ロック→ロックを管理**

1. 1枚目のターミナルでトランザクションを開始します。トランザクションを開始するとターミナルプロンプトが変更されることをご確認ください。
    ```
    USER>tstart

    TL1:USER>
    ```
2. 排他モードの **`Concurrency=4`番**を指定して、`Simple.Human` をオープンしプロパティを修正します。プロパティの修正が終わったら、オブジェクトを保存します（保存後、ステータスを確認してください）。

    ```
    TL1:USER>set human=##class(Simple.Human).%OpenId(1,4,.st)

    TL1:USER>write human.Phone // 後ほど確認します。元のデータをメモしておいてください
    555-222-1111
    TL1:USER>set human.Phone="222-222-2222"

    TL1:USER>set st = human.%Save()

    TL1:USER>write st
    1
    TL1:USER>kill human

    TL1:USER>
    ```
    保存が成功した場合は、トランザクションのコミットやロールバックの前に、オブジェクトの解放を行ってください。

    解放後、使用していたターミナルのプロセス番号を確認するため、`特殊変数$JOB`を`WRITE`で出力します。

    ```
    TL1:USER>write $JOB
    108329
    ```

    ここで、管理ポータルのロック管理画面を参照します（確認前にリロードしてください）。
    ![](./assets/1-MP-Lock1.jpg)

    `$JOB`で確認したプロセスIDの行を確認できます。

    ターミナルでトランザクションのコミット／ロールバック前にオブジェクトの解放を行いました。

    オブジェクトの解放によりロックも解放されるはずですが、`Exclusive e->Delock` と表示され排他ロックが維持されています。

    これは、**トランザクション実行中に取得したロックであるため、ロック解放がトランザクションのコミット／ロールバックまで待たされることを示しています。**


2. 1枚目のターミナルをそのままの状態で2枚目のターミナルをSQLシェルに変更し、SQLによる更新を試します。

    `:s` または `do $SYSTEM.SQL.Shell()` を実行するとSQLシェルに切り替えができます。
    ```  
    USER>:s
    SQL Command Line Shell
    ----------------------------------------------------

    The command prefix is currently set to: <<nothing>>.
    Enter <command>, 'q' to quit, '?' for help.
    [SQL]USER>>select * from Simple.Human
    1.      select * from Simple.Human
    ```

    IRISでは、`READ UNCOMMITTED`がデフォルトであるため、コミット前のデータも参照できます。

<div style="page-break-before: always;"></div>

3. 2枚目のSQL実行環境を`READ COMMITTED`に変更します。

    > 💡メモ：プロンプトが戻らない場合は、ロック管理画面をリロードし情報を確認してみましょう。

    `READ COMMITTED`に変更します。
    ```sql
    [SQL]USER>>start transaction isolation level read committed
    1.      start transaction isolation level read committed

    0 Rows Affected
    statement prepare time(s)/globals/cmds/disk: 0.0126s/2,376/15,663/0ms
            execute time(s)/globals/cmds/disk: 0.0001s/0/78/0ms
                                    query class: %sqlcq.USER.cls14
    ---------------------------------------------------------------------------
    ```

    <div style="page-break-before: always;"></div>

    SELECT文を実行します。
    ```sql
    [SQL]TL1:USER>>select * from Simple.Human
    2.      select * from Simple.Human

    | ID | Name | Phone | Prefecture | Version |
    | -- | -- | -- | -- | -- |


    [SQLCODE: <-114>:<ひとつまたはそれ以上のマッチする行が別のユーザによりロックされています>]
    [%msg: <Unable to acquire shared lock on table Simple.Human for RowID value: 1>]
    0 Rows(s) Affected
    statement prepare time(s)/globals/cmds/disk: 0.0323s/38,618/191,771/0ms
            execute time(s)/globals/cmds/disk: 10.0045s/12/916/2ms
                                    query class: %sqlcq.USER.cls15
    ---------------------------------------------------------------------------
    [SQL]TL1:USER>>
    ```

    SELECT文は共有ロックを取得しようしますが、既に排他モードでロックが取得されているため、ロック取得待ち状態になります。

    ![](./assets/1-MP-Lock-Shared.jpg)


4. 1枚目のターミナルで、トランザクションのロールバックを行います。

    ```
    TL1:USER>trollback

    USER>
    ```
    これにより、ロック管理画面に存在した行が消えます。

<div style="page-break-before: always;"></div>

5. 2枚目のターミナルのSQLシェルを終了します。

    トランザクション開始状態なので`rollback`します。その後で`quit`でシェルを終了します。

    ```
    [SQL]TL1:USER>>rollback
    1.      rollback

    0 Rows Affected
    statement prepare time(s)/globals/cmds/disk: 0.0115s/2,377/13,676/0ms
            execute time(s)/globals/cmds/disk: 0.0705s/15/288/0ms
                                    query class: %sqlcq.USER.cls16
    ---------------------------------------------------------------------------
    [SQL]USER>>quit

    USER>
    ```

以上でObjectScriptでのオブジェクト基本操作は終了です。

お疲れ様でした！

<div style="page-break-before: always;"></div>

## 2. オブジェクト指向でデザインしたクラスの操作

ここからは、以下クラスに対する定義、データ作成方法、SQL実行方法を確認していきます。

![](./assets/Classes0.jpg)

### 2-1. 演習テーマの確認

「本を借りる」をテーマに以下の内容を実装できるクラスを定義します。

>返却についても扱う必要がありますが、演習テーマでは時間の関係で取り扱いません。予めご了承ください

- 会員と非会員とで異なる貸出日数を定義できるようにする

    「人」の基本情報を持つクラスをスーパークラスとし、継承を利用してサブクラス側で貸出日数を変更できるようにする。

- 人の住所は人と常に関連して参照する予定、未入力も許容したい

    住所情報用クラスを作成します。住所情報の参照が常に人の情報と共に扱うケースが多い場合、人の情報に埋め込んで利用する Serial（埋め込み）クラスを利用します。
    
    >住所単体で検索したり操作するケース多い場合は永続クラスが便利です。

- 人の電話番号は、自宅電話と携帯電話など、複数登録できるようにしたい

    電話の種類（家の電話/携帯電話）を指定した登録ができるよう、Array コレクションを使用します。

- 1人の人が何回も本を借りることができるようにしたい

    人と貸出注文を 1 に対する多の関係としてリレーションシップで定義します。

- 1回の貸出で複数冊借りることができるようにしたい

    貸出がないと、貸出詳細も必要ないため、貸出注文 1 枚に複数冊表記の関係を親子のリレーションシップで定義します。

<div style="page-break-before: always;"></div>

クラス図に InterSystems Object のクラス定義項目を合わせた図は以下の通りです。

![](./assets/Classes1.jpg)


<div style="page-break-before: always;"></div>

### 2-2. 継承

「会員と非会員とで異なる貸出日数を定義できるようにする」を実現するクラス定義を作成します。

**継承の確認には[`F1パッケージ`](./src/F1/)を利用します。**

1. `F1.Person`クラスの定義を確認

    [F1.Person](./src/F1/Person.cls)クラスを参照します。

    継承元に `%Persistent` が定義されていますが、`Abstract`属性が付いています。これは、Personクラスに永続機能を持つメソッドなどの提供は`%Persistent`クラスからありますが、Person自身でインスタンスが作成できない状態を示しています。

    ターミナルで`Person`のインスタンスを生成できるか試してみましょう。

    ```
    USER>set p=##class(F1.Person).%New()

    SET p=##CLASS(F1.Person).%New()
    ^
    <METHOD DOES NOT EXIST> *%New,F1.Person
    USER>
    ```

    > 💡メモ：`%New()`メソッドは継承されているはずですが、`Abstract`属性の定義により実行できない状態になっています。

2. `F1.Member`、`F1.General`クラスの定義を確認

    [F1.Member](./src/F1/Member.cls)と [F1.General](./src/F1/General.cls)を参照し、どちらも[F1.Person](./src/F1/Person.cls)を継承していることを確認します。

    [F1.Member](./src/F1/Member.cls)には、追加のプロパティである`AdditionalDays`があり、[F1.Person](./src/F1/Person.cls)で定義したインスタンスメソッド：`GetPeriod()`をオバーライドし、`##super()`を使いスーパークラスのメソッドの中身を実行したあと、オリジナル処理追加しています。

<div style="page-break-before: always;"></div>

3. `F1.Member`、`F1.General`のデータを1件ずつ作成

    ターミナルで以下実行します。
    ```
    set g=##class(F1.General).%New() // General オブジェクト
    set g.UID="P0001",g.Name="テスト太郎"
    set st=g.%Save()
    set m=##class(F1.Member).%New() // Member オブジェクト
    set m.UID="P0002",m.Name="山田太郎",m.AdditionalDays=2
    set st=m.%Save()
    ```

    SQLで実行する場合は以下の通りです。
    ```sql
    insert into F1.Member (UID,Name,AdditionalDays) values('P0003','鈴木一郎',5)
    insert into F1.General (UID,Name) values('P0004','田中五郎')
    ```
    任意件数を作成した後、管理ポータルのSQLメニューで、`F1.Person`、`F1.Member`、`F1.General` それぞれのデータを確認します。

    ![](./assets/2-F1-PersonExtent.jpg)

    スーパークラスである`F1.Person`には、全件ありますが、共通となるプロパティ値のみ格納されています。

    `Member`には、`AdditionalDays`プロパティの値が格納されているのがわかります。

    `Member`、`General`の`ID（レコード ID）`を確認すると、`Person`に含まれる`ID`であることがわかります。

    この確認で、クラス定義の継承関係をテーブル定義でも実装できることがわかりました。


<div style="page-break-before: always;"></div>


4. グローバル変数を確認

    それでは、データの実体であるグローバル変数を確認します。

    **管理ポータル→システムエクスプローラ→グローバル**からグローバル変数を確認します。
    ![](./assets/2-F1-PersonGlobal.jpg)

    `F1.Person`クラスの格納先グローバルである`^F1.PersonD`と`^F1.PersonI`に`F1.Member`クラスと`F1.General`クラスのデータが含まれていることが確認できます（差分プロパティがある `F1.Member`については、サブスクリプトを使用して差分データが管理されていることがわかります）。

5. スーパークラスの`F1.Person`でインスタンスを作成できませんが、オープンできます。確認してみましょう。

    ```
    USER>set p=##class(F1.Person).%OpenId(1)

    USER>write p.GetPeriod()
    テスト太郎さんは一般利用者なので7日間レンタルできます
    7
    ```
    応答として、ID=1 から順番にオープンしながら`GetPeriod()`を実行してください。オブジェクトが変わると動的に出力メッセージも変わることが確認できます（＝ポリモフィズム）。

    ```
    for i=1:1:4 { set p=##class(F1.Person).%OpenId(i) write p.GetPeriod(),! }
    ```

    <div style="page-break-before: always;"></div>

    実行結果は以下の通りです。

    ```
    USER>for i=1:1:4 { set p=##class(F1.Person).%OpenId(i) write p.GetPeriod(),! }
    テスト太郎さんは一般利用者なので7日間レンタルできます
    7
    山田太郎さんはメンバーなので9日間レンタルできます
    9
    鈴木一郎さんはメンバーなので12日間レンタルできます
    12
    田中五郎さんは一般利用者なので7日間レンタルできます
    7

    USER>
    ```
    ターミナルにあるローカル変数を引数無しの`KILL`コマンドで消去します。

#### 補足：依存関係のコンパイル

VSCodeでは、クラス定義ファイルを`Ctrl+s`すると一緒にコンパイルを行いますが、継承のあるクラスの場合は、依存するクラスのコンパイルが必要となります。

ワークスペースの [settings.json](./.vscode/settings.json) に以下の行を追加します。

```
"objectscript.compileFlags": "cukb"
```

<div style="page-break-before: always;"></div>

#### 補足：NoExtent を使う

演習では、`F1.Person`のストレージ定義もサブクラスに継承し、すべてのデータが`F1.Person`で定義されているグローバル変数に格納される形式を取りました。

この方法は、オブジェクトが変わると動的に処理を変えられる多態的な動作には向いていますが、個々のサブクラスだけの操作が中心となる場合は、一旦サブクラスだけの集合を得るための処理が行われるため、不向きです。

この場合、`F1.Person`の定義は継承するが、**データの格納情報があるストレージ定義を継承しない`NoExtent`属性**を利用することで、サブクラス単独のストレージを作成することができます。

以下の操作例は、**一旦既存データを削除する必要があります。**

`NoExtent`属性を利用した例試される場合は以下の手順でご体験ください。

1. データ消去
    ターミナルで以下実行します。
    ```
    do ##class(F1.Person).%KillExtent()
    ```

2. ストレージ定義の削除

    各クラス定義（[F1.Person](./src/F1/Person.cls)、[F1.Member](./src/F1/Member.cls)、[F1.General](./src/F1/General.cls)）を開き、**`Storage Default`**以降の記述を削除します。

    ここではまだ保存せず、次の手順に進みます。

3. Personクラスに`NoExtent`属性を追加

    [F1.Person](./src/F1/Person.cls)を開き、現在の`[Abstract]`の隣に`NoExtent`を追加します。

    修正後のClass文全体：
    ```
    Class F1.Person Extends %Persistent [ Abstract , NoExtent]
    ```

    ここでPersonクラスを`Ctrl+s`で保存します。

    コンパイルが正常終了したら、[F1.Member](./src/F1/Member.cls)、[F1.General](./src/F1/General.cls) クラスを保存します。

4. テーブル定義の状態を確認
    
    `Person`はテーブルとして投影されなくなり、`General`、`Member`のテーブルが参照できることを確認します。

    >💡メモ：管理ポータル→システムエクスプローラ→SQL


<div style="page-break-before: always;"></div>

5. データ作成

    データ作成方法は、ストレージの位置に関わらず同じ方法です。

    ターミナルで以下実行します。
    ```
    set g=##class(F1.General).%New() // General オブジェクト
    set g.UID="P0001",g.Name="テスト太郎"
    set st=g.%Save()
    set m=##class(F1.Member).%New() // Member オブジェクト
    set m.UID="P0002",m.Name="山田太郎",m.AdditionalDays=2
    set st=m.%Save()
    ```

6. データの確認

    まずは、`F1.General`と`F1.Member`のテーブルの中身を確認します。
    ![](./assets/2-F1-NoExtentTables.jpg)

    <div style="page-break-before: always;"></div>

    次に、グローバル変数を確認します。

    >💡メモ：**管理ポータル→システムエクスプローラ→グローバル**

    ![](./assets/2-F1-NoExtentGlobals.jpg)


<div style="page-break-before: always;"></div>

ここまでの流れで、`NoExtent`を`F1.Person`に指定することで、`F1.Person`にストレージを持たせず、`F1.Member`と`F1.General`それぞれ個別にデータが格納される構造に変更できました。

以降の内容は、`F1.Person`にストレージがある方法を試したいので、作成したデータ、変更した定義を修正します。

7. データ消去
    ターミナルで以下実行します。
    ```
    do ##class(F1.Member).%KillExtent()
    do ##class(F1.General).%KillExtent()
    ```

8. ストレージ定義の削除

    `Member`と`General`クラス（[F1.Member](./src/F1/Member.cls)、[F1.General](./src/F1/General.cls)）を開き、`Storage Default` 以降の記述を削除します。

    ここではまだ保存せず、次の手順に進みます。

9. `F1.Person`クラスに`NoExtent`属性を削除

    [F1.Person](./src/F1/Person.cls)を開き、現在の`[Abstract]`の隣の`NoExtent`を削除します。

    修正後のClass文全体：
    ```
    Class F1.Person Extends %Persistent [Abstract]
    ```

    ここで`F1.Person`クラスを`Ctrl+s`で保存します。

    コンパイルが正常終了したら、[F1.Member](./src/F1/Member.cls)、[F1.General](./src/F1/General.cls) クラスを保存します。

10. テーブル定義の状態を確認
    
    Personはテーブルとして投影されます。また、General、Memberのテーブルが参照できることを確認します。

    >💡メモ：**管理ポータル→システムエクスプローラ→SQL**

<div style="page-break-before: always;"></div>


11. データ作成

    ターミナルで以下実行します。
    ```
    set g=##class(F1.General).%New() // General オブジェクト
    set g.UID="P0001",g.Name="テスト太郎"
    set st=g.%Save()
    set m=##class(F1.Member).%New() // Member オブジェクト
    set m.UID="P0002",m.Name="山田太郎",m.AdditionalDays=2
    set st=m.%Save()
    ```

12. データの確認

    `Person`、`General`、`Member`それぞれのテーブルに情報があることを確認します。

    また、グローバル変数は`^F1.PersonD`にすべての情報が格納される演習の構造に変わったことを確認してください。

<div style="page-break-before: always;"></div>

### 2-3. オブジェクト参照

**オブジェクト参照の確認には[`F1パッケージ`](./src/F1/)を利用します。**

![](./assets/2-F1-BookAndStock.jpg)

クラス図に合わせたクラスは、[src/F1/Book.cls](./src/F1/Book.cls)と[src/F1/Stock.cls](./src/F1/Stock.cls) にありますが、**未保存です。**

現時点のクラス定義には、`F1.Book`クラスに用意する`Stock`プロパティの定義はありませんので、追加してみましょう。

1. [`F1.Stock`](./src/F1/Stock.cls)の保存
   
   この後`F1.Book`クラスから参照するため、先に`Ctrl+s`で保存します。

2. `Stock`プロパティの追加

    [`F1.Book`](./src/F1/Book.cls)に、タイプが`F1.Stock`のStockプロパティを定義し、`Ctrl+s`で保存します。

    ```
    Property Stock As Stock;
    ```

    >💡メモ：同じパッケージ内クラスをタイプに指定する場合、パッケージ名を省略できます。

<div style="page-break-before: always;"></div>

2. `F1.Book`クラスと`F1.Stock`クラスにデータを登録

    本の在庫の初期値は`10`冊とデータを作成します。

    >💡メモ：一括で作成するクラスメソッドの用意もあります。
    > ```
    > do ##class(F1.Utils).InitBook()
    > ```

    ターミナルで1コマンドずつ実行する場合は、以下の通りです。

    ```
    set s1=##class(F1.Stock).%New()
    set s1.StockVolume=10
    set b1=##class(F1.Book).%New()
    set b1.BID="B0001",b1.BookName="騎士団長殺し :第 1 部 顕れるイデア編"
    set b1.Stock=s1
    set st=b1.%Save()
    kill
    set s1=##class(F1.Stock).%New()
    set s1.StockVolume=10
    set b1=##class(F1.Book).%New()
    set b1.BID="B0002",b1.BookName="応仁の乱 - 戦国時代を生んだ大乱"
    set b1.Stock=s1
    set st=b1.%Save()
    kill
    ```

3. データの確認

    管理ポータルのSQL画面でデータを確認します。

    ![](./assets/2-F1-BookStockObjectReference.jpg)
    `F1.Book`の`Stock`プロパティ（参照元プロパティ）はテーブルに投影されると、`F1.Stock`のレコードをリンクする外部キーカラムとして投影されます。
    
    ですが、外部キー制約は自動的には付与されていません。

<div style="page-break-before: always;"></div>


4. 外部キーが設定されていないことを確認

    外部キー制約が自動的に付与されないことを確認するため、`F1.Stock`で`F1.Book`からリンクされているレコードを1件削除します。
    
    SQLかオブジェクトの操作、どちらか一方の方法で削除してください。

    - SQL
        ```sql
        DELETE FROM F1.Stock WHERE ID=1
        ```
    
    - オブジェクト

        ```
        set status=##class(F1.Stock).%DeleteId(1)
        ```

    ![](./assets/2-F1-BookStockObjectReferenceAfterDelete.jpg)


    `F1．Book`テーブルの`Stockカラム`には、**リンク先レコードの`ID`番号が残ったまま**であることがわかります。

    現時点のオブジェクト参照は、`F1.Book`から`F1.Stock`への参照です。逆方向である`F1.Stock`から`F1.Book`への参照定義がありません。

    つまり、オブジェクト参照は単一方向の定義であるため、参照先の削除、変更を検知することができません（双方向定義のリレーションシップであれば検知できます）。

    これを補うため、**オブジェクト参照を行うプロパティには、外部キー制約を付けることを推奨しています。**

<div style="page-break-before: always;"></div>

5. 外部キー制約を追加

    [`F1.Book`](./src/F1/Book.cls)クラスの`Stockプロパティ`に対して外部キー制約を付け足します。

    VSCodeの入力候補から`Foreign Key`定義を追加します。追加後、コンパイルを行います。

    ![](./assets/2-F1-BookAndStock-FK.jpg)

    追加する定義全体は以下の通りです。

    ```
    ForeignKey StockFK(Stock) References F1.Stock();
    ```

    定義が完了したら`Ctrl+s`で保存します。


6. 削除のテスト

    再度、`F1.Book`テーブルの`Stock`カラムからリンクされている`F1.Stock`テーブルのレコードを`1`件削除します。外部キー制約によりエラーが発生します（オブジェクト操作も同様です）。

   - SQLの例
        ![](./assets/2-F1-BookAndStockFKTest-SQL.jpg)

   - オブジェクトの例
        ```
        USER>set status=##class(F1.Stock).%DeleteId(2)

        USER>write $system.Status.GetErrorText(status)
        エラー #5831: F1.Stock 内のオブジェクト DELETE の外部キー制約(F1.Book)が失敗します: 少なくとも1つのオブジェクトがキー %%IDKEY を参照しています。
        ``` 

<div style="page-break-before: always;"></div>

7. データの再作成

    外部キー制約設定前の不正な削除があるため、一旦データを再作成します。

    予め用意している以下メソッドを順番に呼び出し、2件の`F1.Book`と対応する`F1.Stock`を作成します。

    ```
    do ##class(F1.Utils).DestroyAll()
    do ##class(F1.Utils).CreateAll()
    ```

8. SQLで矢印構文（暗黙結合）を試す

    書誌名（`F1.Book`の`BookName`）一覧とその在庫数（`F1.Stock`の`StockVolume`）を表示する SQL文を記述します。

    通常のSQL：
    ```sql
    select b.BookName ,s.StockVolume from F1.Book b left join F1.Stock s
    on b.Stock=s.ID
    ```
    矢印構文：
    ```sql
    select BookName,Stock->StockVolume from F1.Book
    ```

    SQLでもオブジェクトの数珠繋ぎ構文のようなイメージで記述ができました。

    この構文は、オブジェクト参照を定義した`Stock`プロパティのように、SQLの外部キーとして投影されるカラムがある場合に利用できます。

    この後登場する、コレクションやリレーションシップ定義でも利用できるので、順番に確認していきます。


<div style="page-break-before: always;"></div>

### 2-4. オブジェクト参照：埋め込み（Serial）クラス

「人の住所は人と常に関連して参照する予定、未入力も許容したい」を実装する埋め込みクラスのオブジェクト参照を作成します。

![](./assets/2-F1-Address-Class.jpg)


<div style="page-break-before: always;"></div>

**埋め込みクラスの確認には[`F1パッケージ`](./src/F1/)を利用します。**


現時点で、`F1.Person`には、以下の値が登録されています（任意に追加／編集したデータを除きます）。

ID|Name|UID
--|--|--
1|テスト太郎|P0001
2|山田太郎|P0002

確認手順は以下の通りです。

1. 埋め込みクラス：`F1.Address`クラスの確認

    `F1.Address`クラスを埋め込みクラスとして定義した[src/F1/Address.cls](./src/F1/Address.cls)を開きます（`%SerialObject`を継承しています）。

    `%SerialObject`の継承は以下のように定義されています。
    ```
    Class F1.Address Extends %SerialObject
    ```

    このクラス単独で永続化の機能がないため、現時点ではテーブルとして投影されていないことを、管理ポータルのSQLメニューで確認してください。


<div style="page-break-before: always;"></div>

2. `F1.Person`に`Address`プロパティを追加

    人の情報に埋め込みたいため、[`F1.Person`](./src/F1/Person.cls)クラスに`Address`プロパティを追加し、参照先を`F1.Address`クラスとします。

    ```
    Property Address As F1.Address;
    ```
    定義後、`Ctrl+s`で保存します。

    >💡メモ：出力ウィンドウでコンパイル結果を確認してください。`F1.Person`だけでなく、サブクラスの`F1.Member`、`F1.General`も一括でコンパイルされていることを確認しましょう。
    > <br>もし、一括コンパイルが行われていない場合は、「依存するクラスのコンパイル」を指定するコンパイルフラグを追加してください。<br> 参考：[補足：依存関係のコンパイル](#補足依存関係のコンパイル)

3. `F1.Person`のオブジェクトに対して住所情報を追加

    `F1.Address`クラスのインスタンスを生成しプロパティを設定した後、`F1.Person`クラスの`Address`プロパティに住所オブジェクトを割り当てて保存します。

    以下の例は、`ID`でのオープン（`set g=##class(F1.Person).%OpenId(1)`）ではなく、クラスに定義したユニーク設定のプロパティ値を利用したオープン方法です。

    ```
    kill
    // ユニークインデックスを使ったオープン
    set p1=##class(F1.Person).UIDIndexOpen("P0001")
    // 埋め込みオブジェクトの生成
    set ad1=##class(F1.Address).%New()
    set ad1.Zip="160-0023",ad1.Pref="東京都",ad1.City="新宿区",ad1.Other1="西新宿"
    set p1.Address=ad1 // 埋め込みオブジェクトの代入
    set st=p1.%Save()
    ```

    >💡メモ：`F1.Person`ではなく、`F1.Member`、`F1.General`オブジェクトのインスタンスをオープンする方法でも割り当てはできます。<br>例では、スーパークラスである`Person`をオープンし`Address`プロパティの値を登録しています。
    >実体は`General`か`Member`で作成されていますが、スーパークラスの`Person`に定義された `Address`はどちらのサブクラスにも提供される共通プロパティのため、`Person`オブジェクトとで設定しても問題ありません。

    <div style="page-break-before: always;"></div>

    この他、`F1.Person`オブジェクトを1件オープンし、`Address.City`など埋め込みプロパティを指定しながら設定します（**この方法は`Persistent`クラスのオブジェクト参照の場合は使用できません。埋め込みクラスの参照だからできる方法です**）。

    ```
    // 普通のオープン
    set p2=##class(F1.Person).%OpenId(2)
    set p2.Address.Zip="111-2222",p2.Address.Pref="北海道",p2.Address.City="札幌市"
    set st=p2.%Save()
    ```

4. SQLでデータ追加
    `F1.Member`か`F1.General`テーブルのレコードに対して、SQLで住所情報を追加します。

    >💡メモ：**埋め込み元プロパティ名_埋め込みクラスのプロパティ名**でアクセスできます。

    現在のデータに合わせて以下選択して実行してください。

    - `ID=3`の`F1.Person`が存在する場合：
        ```sql
        update F1.Person
        set Address_Zip='222-3333',Address_Pref='沖縄県',Address_City='那覇市'
        where ID=3
        ```
    - `ID=3`の`F1.Person`が存在しない場合：
        ```sql
        INSERT INTO F1.General (Name,UID,Address_Zip,Address_Pref,Address_City)
        VALUES('鈴木太郎','P0003','222-3333','沖縄県','那覇市')
        ```
    <div style="page-break-before: always;"></div>

    管理ポータルで住所情報が正しく登録できたか確認します。

    ![](./assets/2-F1-Address-InsertData.jpg)

    グローバル変数は以下のように、`F1.Person`の一部として`Address`プロパティの情報が登録されます。
    ![](./assets/2-F1-Address-Global.jpg)


### 2-5. コレクション

「人の電話番号は、自宅電話と携帯電話など、複数登録できるようにしたい」を実装するためにコレクションプロパティを追加します。

人の連絡先情報として電話番号の登録を行います。携帯も家の電話も両方登録できるようにコレクションを使します。

演習ではコレクションの`Array`を使用して、携帯電話の場合は`Mobile`、家の電話の場合は`Home`を指定しながら登録します。

**コレクションの確認には[`F2パッケージ`](./src/F2/)を利用します。[`F1パッケージ`](./src/F1/)以下のクラス定義は、一旦閉じください。**

現時点で、`F2.Person`には以下の値が登録されています（任意に追加／編集したデータを除きます）。

ID|Name|UID
--|--|--
1|テスト太郎|P0001
2|山田太郎|P0002



<div style="page-break-before: always;"></div>

1. `Phone`プロパティを`Array`コレクションとして追加
    
    [`F2.Person`](./src/F2/Person.cls)クラスに`Phone`プロパティを`Array`コレクションを追加として定義します。
    
    登録する値は、ハイフンが入った状態の電話番号を使用するため、文字列が登録できるように定義します。

    定義文は以下の通りです。
    ```
    Property Phone As array Of %String;
    ```

    定義が完了したら`Ctrl+s`でコンパイルしてください。
    
    「依存したクラスのコンパイル」オプションが付いている場合、以下のコンパイル結果が表示されます。

    ```
    03/09/2026 15:08:27 に修飾子 'cukb' でコンパイルを開始しました。
    , 3 クラスをコンパイル中
    クラスのコンパイル中 F2.Person
    クラスのコンパイル中 F2.General
    クラスのコンパイル中 F2.Member
    テーブルのコンパイル中 F2.General_Phone
    テーブルのコンパイル中 F2.General
    テーブルのコンパイル中 F2.Member
    テーブルのコンパイル中 F2.Member_Phone
    テーブルのコンパイル中 F2.Person_Phone
    テーブルのコンパイル中 F2.Person
    ルーチンのコンパイル中 F2.PersonPhone.1
    ルーチンのコンパイル中 F2.Person.1
    ルーチンのコンパイル中 F2.GeneralPhone.1
    ルーチンのコンパイル中 F2.MemberPhone.1
    ルーチンのコンパイル中 F2.General.1
    ルーチンのコンパイル中 F2.Member.1
    コンパイルが正常に終了しました (所要時間: 0.189秒)。
    ```

    依存したクラスのコンパイルができていない場合は、[補足：依存関係のコンパイル](#補足依存関係のコンパイル)をご参照ください。

<div style="page-break-before: always;"></div>

2. `Phone`プロパティにオブジェクト操作で値を登録します。

    [`F2.Utils`](./src/F2/Utils.cls)の`AddPhone()`を実行するか、ターミナルで以下実行してください。

    メソッドの場合：
    ```
    do ##class(F2.Utils).AddPhone()
    ```

    1コマンドずつ実行する場合：
    ```
    kill
    // UID が P0001 のオブジェクトをロードし、Phone プロパティに Home と Mobile を登録する
    set p=##class(F2.Person).UIDIndexOpen("P0001")
    do p.Phone.SetAt("03-5321-6200","Home")
    do p.Phone.SetAt("090-111-2222","Mobile")
    set st=p.%Save()
    ```

3. データの確認

    - オブジェクトでの確認
        ```
        set p=##class(F2.Person).UIDIndexOpen("P0001")
        write p.Phone.Count()
        ```
        `2`が返ります。
        ```
        write p.Phone.GetAt("Mobile")
        ```
        `090-111-2222`が返ります。
        ```
        write p.Phone.GetAt("Home")
        ```
        `03-5321-6200`が返ります。

        <div style="page-break-before: always;"></div>
        
        GetNext()メソッドの利用例
        ```
        write p.Phone.GetNext(.key)
        ```
        `03-5321-6200`が返ります。
        ```
        write key
        ```
        `Home`が返ります。
        ```
        write p.Phone.GetNext(.key)
        ```
        `090-111-2222`が返ります。
        ```
        write key
        ```
        `Mobile`が返ります。

    - SQLで確認します。

        **💡`F2`スキーマに変更後ご確認ください。**

        コレクションテーブル`F2.Person_Phone`や`F2.Member_Phone`、`F2.General_Phone`ができていることを確認してください。

        ![](./assets/2-F2-Phone-SQL.jpg)


<div style="page-break-before: always;"></div>

1. `Array`コレクションで作成されたコレクションテーブルを利用して、暗黙結合構文を試します。

    コレクションテーブルから親テーブルへのアクセス：
    ```sql
    select Person->Name,Person->Address_City
    from F2.Person_Phone
    group by Person->Name
    ```
    ![](./assets/2-F2-Phone-colletion-parent.jpg)

    親テーブルからコレクションテーブルへのアクセス：
    ```sql
    select Name,Person_Phone->element_key,Person_Phone->Phone from F2.Person
    where Person_Phone->Phone is not null
    ```
    ![](./assets/2-F2-Phone-parent-collection.jpg)


<div style="page-break-before: always;"></div>

### 2-6. リレーションシップ（親子）

**リレーションシップの確認には[`F3パッケージ`](./src/F3/)を利用します。[`F1パッケージ`](./src/F1/)および[`F2パッケージ`](./src/F2/)以下のクラス定義は、一旦閉じください。**

現時点で、`F3.Person`には以下の値が登録されています（任意に追加／編集したデータを除きます）。

ID|Name|UID
--|--|--
1|テスト太郎|P0001
2|山田太郎|P0002

`F3.Book`には以下の値が登録されています。

ID|BID|BookName|Stock
--|--|--|--
1|B0001|騎士団長殺し :第 1 部 顕れるイデア編|1
2|B0002|応仁の乱 - 戦国時代を生んだ大乱|2

これらデータの一括登録は、[F3.Utils](./src/F3/Utils.cls)の以下メソッドで作成しています（実行不要です）。
```
do ##class(F3.Utils).CreateAll()
```
準備データを利用して以下、リレーションシップ（親子）の動作を確認します。


<div style="page-break-before: always;"></div>

ここからは、**「1回の貸出で複数冊借りることができるようにしたい」を実装するクラスを作成します。**

貸出注文（`BOrder`）を親とし、貸出詳細（`BOrderItem`）を子とする親子のリレーションシップを定義します。

![](./assets/2-F3-RelationShip-ParentChildren-class.jpg)

使用する2つのクラスの骨格は作成済です。以下ファイルを利用してリレーションシップ定義の動作を確認していきます。

- `F3.BOrder` : [src/F3/BOrder.cls](./src/F3/BOrder.cls)

    プロパティ|データタイプ|用途
    --|--|--
    OrderNum|%String|注文番号登録

- `F3.BOrderItem` : [src/F3/BOrderItem.cls](./src/F3/BOrderItem.cls) 

    プロパティ|データタイプ|用途
    --|--|--
    Num|%Numeric|冊数
    Book|F3.Book|借りる本


<div style="page-break-before: always;"></div>

1. リレーションシッププロパティの追加

    以下の図は、[`F3.BOrder`](./src/F3/BOrder.cls)クラス（親）に`Items`プロパティを追加し、参照先子オブジェクトを `F3.BOrderItem`クラスで定義、`F3.BOrderItem`クラスに用意する対応するプロパティは、`MyOrder`プロパティを定義したときの図です。

    ![](./assets/2-F3-RelationShip-ParentChildren-class.jpg)

    貸出注文（`BOrder`）がなければ、貸出詳細（`BOrderItem`）は存在しないため、リレーションシップの親子で定義します。

    <div style="page-break-before: always;"></div>

    VSCodeの入力候補を利用して`RelationShip`プロパティを定義しましょう（指示があるまで保存をしないでください）。

    [`F3.BOrder`](./src/F3/BOrder.cls)側の定義：

    以下のリレーションシッププロパティ定義前に、一旦`Ctrl+s`で`F3.BOrder`クラスを保存します。
    
    保存後、以下追加してください。
    ```
    Relationship Items As F3.BOrderItem [ Cardinality = children, Inverse = MyOrder ];
    ```
    ![](./assets/2-F3-RelationShip-VSCode-hint.jpg)

    づついて、`F3.BOrderItem`クラスを修正します。

    [`F3.BOrderItem`](./src/F3/BOrderItem.cls)側の定義：
    ```
    Relationship MyOrder As F3.BOrder [ Cardinality = parent, Inverse = Items ];
    ```
    [`F3.BOrderItem`](./src/F3/BOrderItem.cls)の定義を追加し終わったら、`F3.BOrderItem`クラスを`Ctrl+s`で保存します。

    >この時点でコンパイルエラーが出ますが、次のコンパイルで解決します。

    再度、[`F3.BOrder`](./src/F3/BOrder.cls)を開き、`Ctrl+s`でコンパイルします。

    コンパイル結果を確認します。以下のように`F3.BOrder`と`F3.BOrderItem`がコンパイルされていれば準備完了です。
    ```
    03/09/2026 16:19:40 に修飾子 'cukb' でコンパイルを開始しました。
    , 2 クラスをコンパイル中
    クラスのコンパイル中 F3.BOrder
    クラスのコンパイル中 F3.BOrderItem
    テーブルのコンパイル中 F3.BOrderItem
    テーブルのコンパイル中 F3.BOrder
    ルーチンのコンパイル中 F3.BOrder.1
    ルーチンのコンパイル中 F3.BOrderItem.1
    コンパイルが正常に終了しました (所要時間: 0.183秒)。
    ```

    `F3.BOrder`がコンパイルされていない場合は、`F3.BOrder`を開き、`Ctrl+s`で保存します。


<div style="page-break-before: always;"></div>

2. オブジェクト操作でデータ登録

    親子リレーションシップの場合、子オブジェクトは親オブジェクトとの関連が必須のため、子オブジェクトだけの保存はできません。
    
    また、依存関係がある場合や参照元から保存を行う場合、関連先を一括で保存します。

    以下の例は、親オブジェクトから子オブジェクトを割り当てる例です。

    ```
    set bo1=##class(F3.BOrder).%New()
    set bo1.OrderNum="BON0001"
    set book1=##class(F3.Book).BIDIndexOpen("B0001") // 登録済の本を 1 件割り当てます
    set book1.Stock.StockVolume=book1.Stock.StockVolume-1 // 在庫を減らす
    set item1=##class(F3.BOrderItem).%New()
    set item1.Book=book1,item1.Num=1
    do bo1.Items.Insert(item1)
    set st=bo1.%Save() // 子オブジェクトも一緒に保存
    set st=book1.%Save()
    ```

    以下の例は、子オブジェクトから親オブジェクトを割り当てる例です。
    ```
    set bo2=##class(F3.BOrder).%New()
    set bo2.OrderNum="BON0002"
    set book2=##class(F3.Book).BIDIndexOpen("B0002")
    set book2.Stock.StockVolume=book2.Stock.StockVolume-1 // 在庫を減らす
    set item2=##class(F3.BOrderItem).%New()
    set item2.Book=book2,item2.Num=1
    set item2.MyOrder=bo2 // 子から親を割り当てる
    set st=item2.%Save() // 子の保存は親の保存も必須なので親子一緒に保存
    set st=book2.%Save()
    ```

<div style="page-break-before: always;"></div>

3. データの確認（SQL）

    **スキーマを`F3`に変更してからご確認ください。**

    管理ポータルで`F3.BOrder`、`F3.BOrderItem`のデータを確認します。

    ![](./assets/2-F3-RelationShip-ParentChildren-SQL.jpg)

    親子それぞれでテーブルが存在しています。また子側の`ID`が親`ID`との`複合ID（親 ID||子 ID）`であることがわかります。

4. データの確認（グローバル）

    作成したデータを管理ポータルのグローバルメニューで確認します（**フィルタを`F3*`とすると確認しやすいです**）。

    ![](./assets/2-F3-RelationShip-ParentChildren-Global.jpg)

    `^F3.BOrderItemD`は存在せず、`^F3.BOrderD`に親子データが格納されていることがわかります。

    親子リレーションシップでリレーションシップ後に初回コンパイルを行うと、実データも定義と一緒で、子が親に含まれる状態で格納されます。

    >リレーションシップ定義の前に初回コンパイルが終わっている場合は、親も子もそれぞれで単独のストレージを持ちます（＝別々のグローバルに格納されます）。

**親子は、常に一緒に操作されることを前提とした定義です。また親を消すと子も消えるため、1に対する多の情報をそれぞれ単独で操作したい場合には適していません。**


<div style="page-break-before: always;"></div>

### 2-7. リレーションシップ（1対多）

**リレーションシップの確認には[`F3パッケージ`](./src/F3/)を利用します。[`F1パッケージ`](./src/F1/)および[`F2パッケージ`](./src/F2/)以下のクラス定義は、一旦閉じください。**

現時点で、`F3.Person`には以下の値が登録されています（任意に追加／編集したデータを除きます）。

ID|Name|UID
--|--|--
1|テスト太郎|P0001
2|山田太郎|P0002

`F3.Book`には以下の値が登録されています。

ID|BID|BookName|Stock
--|--|--|--
1|B0001|騎士団長殺し :第 1 部 顕れるイデア編|1
2|B0002|応仁の乱 - 戦国時代を生んだ大乱|2

これらデータの一括登録は、[F3.Utils](./src/F3/Utils.cls)の以下メソッドで作成しています（実行不要です）。
```
do ##class(F3.Utils).CreateAll()
```
**以下、1対多のリレーションシップ定義の演習は、上記情報に加え、[2-6. リレーションシップ親子](#2-6-リレーションシップ親子)の演習が完了していることが前提です。**


<div style="page-break-before: always;"></div>

ここからは、「1人の人が何回も本を借りることができるようにしたい」を実装するため、`F3.Person`（人）と `F3.BOrder`（貸出注文）を**1対多のリレーションシップ**で定義します。

![](./assets/2-F3-RelationShip-OneMany-class.jpg)

1. `F3.Person`クラスにリレーションシップ定義を追加

    [`F3.Person.cls`](./src/F3/Person.cls)（人）クラスを開いた状態でリレーションシッププロパティ：`BOrder`を追加し、プロパティのタイプとして、`F3.BOrder`クラスを設定しています。

    対応する[`F3.BOrder.cls`](./src/F3/BOrder.cls)は`Person`に対して多側となるため、`Cardinality`には`many`を定義し、`Inverse`には`Person`プロパティを設定します。

    ```
    Relationship BOrder As F3.BOrder [ Cardinality = many, Inverse = Person ];
    ```
    `F3.Person`を`Ctrl+s`で保存します。


<div style="page-break-before: always;"></div>

1. `F3.BOrder`クラスにリレーションシップ定義を追加

    [`F3.BOrder.cls`](./src/F3/BOrder.cls)クラスには、リレーションシップ `Person`を用意し、プロパティのタイプとして`F3.Person`を設定します。

    対応する`F3.Person.cls`クラスには、`BOrder` に対して1側となるため、`Cardinality`には`one`を設定し、`Inverse`には、`BOrder`を定義します。
    ```
    Relationship Person As F3.Person [ Cardinality = one, Inverse = BOrder ];
    ```
    作成したリレーションシッププロパティ：`Person` に対してインデックスを定義します。
    ```
    Index PersonIndex On Person;
    ```

    `F3.BOrder`クラスを`Ctrl+s`で保存します。

    再度、[`F3.Person`](./src/F3/Person.cls)を`Ctrl+s`で保存します。

    これで`Person`と`BOrder`の1対多の定義は完成です。

2. データ作成

    - 多側から1側を割り当てる例
        ```
        set p1=##class(F3.Person).UIDIndexOpen("P0001")
        set bo1=##class(F3.BOrder).%OpenId(1)
        set bo1.Person=p1
        set st=p1.%Save()
        ```

    - 1側から多側を割り当てる例
        ```
        set p2=##class(F3.Person).UIDIndexOpen("P0002")
        set bo2=##class(F3.BOrder).%OpenId(2)
        do p2.BOrder.Insert(bo2)
        set st=bo2.%Save()
        ```

    ターミナルのローカル変数を`KILL`コマンドで一旦全消去します。

<div style="page-break-before: always;"></div>


3. データ確認（SQL）

    管理ポータルのSQLメニューで確認します。

    ![](./assets/2-F3-RelationShip-OneMany-SQL.jpg)


4. データ確認（グローバル）

    管理ポータルのグローバルメニューで確認します。

    親子リレーションシップとは異なり、1側、多側のデータはそれぞれ独立したグローバル変数に格納されます。


<div style="page-break-before: always;"></div>

5.  オブジェクトのスィズリング

    遅延ローディーングを試すため、新しいターミナルを開いてください。

    1. `Person`オブジェクトを1件オープン

        ```
        set person=##class(F3.Person).%OpenId(1)
        ```
    2. `Person`の貸出依頼である`BOrder`オブジェクトを変数に代入します。

        ```
        set bo=person.BOrder.GetAt(1)
        ```
    3. 現在のプロセスに存在するインスタンス一覧を表示

        ```
        do $system.OBJ.ShowObjects()
        ```
    4. `BOrder`オブジェクトが格納された変数を消去します。

        ```
        kill bo
        ```
    5. 再度、インスタンス一覧を表示します（3の再度実行）。

    6. `BOrder`オブジェクトをアンスィズルします。この後、再度インスタンス一覧を表示します（3の再度実行）

        ```
        do person.BOrder.%UnSwizzleAt(1)
        ```

    この流れから、遅延ローティング（スウィズリング）でオープンされたオブジェクトは明示的に`%UnSwizzleAt()`を実行する必要があることが確認できました。

    `FOR`文などで**繰り返し大量の多側／子側オブジェクトをオープンする際、ご利用ください。**


<div style="page-break-before: always;"></div>

#### 補足：リレーションシップの矢印構文

ここまで作成した親子、1 対多リレーションシップの定義を利用して、暗黙結合（矢印構文）を試します。

- 本ごとの在庫数を取得

    ```sql
    select Book->BookName,Book->Stock->StockVolume ,Book->Stock->UpdateTimeStamp 
    from F3.BOrderItem
    group by Book
    order by Book->Stock->UpdateTimeStamp desc,Book->Stock->StockVolume
    ```
- レンタル冊数の多い人順の表示
    ```sql
    select MyOrder->Person->Name,Sum(Num) as レンタル冊数 from F3.BOrderItem
    group by MyOrder->Person
    order by レンタル冊数 desc    
    ```
- レンタル回数の多い人順に表示
    ```sql
    select Person->Name, Count(%ID) as レンタル回数 from F3.BOrder
    group by Person
    order by レンタル回数 desc
    ```
- ある本を借りた人は誰？
    ```sql
    select Book->BookName,MyOrder->Person->Name
    from F3.BOrderItem
    where Book->BID='B0001'
    ```

<div style="page-break-before: always;"></div>

### 2-8. インデックス

インデックスの維持管理方法について学習します。

>お時間の関係で、SQLのチューニングに関する情報（例：統計データの読み方）は含まれません。

**インデックスの演習は、[`F4パッケージ`](./src/F4/)を利用します。[`F1パッケージ`](./src/F1/)および[`F2パッケージ`](./src/F2/)、[`F3パッケージ`](./src/F3/)以下のクラス定義は、一旦閉じください。**

>F4パッケージ以下のデータは、予め200件の`F4.Person`データを以下メソッドで追加しています（実行不要です）。
>```
>do ##class(F4.Utils).AddPerson(200)
>```

**テーマ：都道府県別貸出数を調査するため、`F4.Address`クラスの`Pref`プロパティに対してインデックスを定義します。**

1. データの確認

    [`F4.Person`](./src/F4/Person.cls)が`200件`追加されていることを管理ポータルのSQLメニューで確認してください。

<div style="page-break-before: always;"></div>

2. 確認に使用するSQLの確認

    1件以上の検索結果を持つように、Whereに指定する都道府県名を変更してください。

    ```sql
    select Count(Book->BookName) as 貸出数, Book->BookName
    from F4.BOrderItem
    where MyOrder->Person->Address_Pref='静岡県'
    group by Book->BookName
    order by 貸出数 desc
    ```

    結果が出るようになったらクエリ実行タブにある「クエリプラン」ボタンをクリックし、現在のプランはインデックス未使用であることを確認します。

    ![](./assets/2-F4-QueryPlanWithoutIndex.jpg)

<div style="page-break-before: always;"></div>

3. インデックス定義の追加

    `F4.General`、`F4.Member`の`Address_Pref`に対してインデックスを定義します。

    この場合、[`F4.Person`](./src/F4/Person.cls)にインデックスを定義することで両クラスに対応するインデックスが定義できます。

    [`F4.Person`](./src/F4/Person.cls)に以下の定義を追加し、`Ctrl+s`で保存します。

    ```
    Index AddressIdx On Address.Pref;
    ```


<div style="page-break-before: always;"></div>

4. インデックス定義後のSQL実行
    再度、2番のSQLを実行します。

    結果はどうなりましたか？

    詳細を確認するには、クエリプランを参照します。
    
    ![](./assets/2-F4-QueryPlanWithIndex.jpg)

    >💡メモ：インデックス定義を追加し、コンパイルしたことで対象テーブルに対するクエリキャッシュが解放されます。そのため、次回実行時は、新プランでクエリを実行します。


<div style="page-break-before: always;"></div>

5. インデックス再構築
    
    **クラス定義を利用した開発の場合、定義のコンパイルにより、既存データは影響を受けないため、手動によるインデックス再構築を行う必要があります。**

    以下の手順は、インデックス定義から再構築完了までの間、クエリオプティマイザに新しいインデックスを選択させないようにする方法です。
    
    ターミナルで以下実行します。

    1. 新しいインデックス定義をオプティマイザから「選択不可能」な状態にする。

        ```
        set st=$system.SQL.Util.SetMapSelectability("F4.Person","AddressIdx",0)
        ```

        >💡メモ：既にインデックス定義を追加しているため、管理ポータのSQLメニューでは、上記実行により、インデックス定義は**選択不可能**に変わります。
        >![](./assets/2-F4-IndexMap0.jpg)


    <div style="page-break-before: always;"></div>

    2. インデックスを定義する

        ここでは既に定義していますので次の手順に進んでください。

    3. プランを確認する

        インデックスが利用されないプランであることを確認します。

        例）
        ![](./assets/2-F4-QueryPlanWithoutIndex.jpg)

    <div style="page-break-before: always;"></div>

    4. インデックス再構築

        管理ポータル、または、以下コマンドで実行します。

        ```
        Do ##class(F4.Person).%BuildIndices($LB("AddressIdx"))
        ```
    
        インデックス再構築後、1番で設定した`オプティマイザ「選択不可能」`の状態が`「選択可能」`に自動で変わります。

        ![](./assets/2-F4-IndexMap1.jpg)

   
    5. 管理ポータルのクエリ実行タブの「クエリプラン」を参照します。

        結果が正しく返ること、インデックスを利用するプランに変更されていることを確認できます。

        ![](./assets/2-F4-QueryPlanWithIndex.jpg)


以上ですべての演習は終了です。

お疲れ様でした！