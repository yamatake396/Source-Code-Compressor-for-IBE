# Source Code Compressor for IBE
> [!WARNING]
> Windows以外では動作しません！

Visual Studioの指定されたソリューション内のプロジェクトにある .c ファイルをzipファイルに圧縮します。

主に .c ファイルのみを抽出しなければならない環境で使用します。

## 導入方法
1. 右側の [Releases](https://github.com/yamatake396/Source-Code-Compressor-for-IBE/releases) に移動します。
2. 最新バージョンのリリースの sscforibe.bat をクリックしてダウンロードします。
3. sscforibe.bat をソリューション群があるフォルダに入れます。（パスの例: C:\username\Joron\sscforibe.bat）
4. お好みでショートカットを作成します。

## 実行方法
1. 導入した sscforibe.bat を実行します。
2. ディレクトリの確認をしてEnterを押します。
3. ソリューション名を入力します。
4. 圧縮するファイルを確認してEnterを押します。
5. 必要に応じて e を入力してエクスプローラーを開きます。

## 注意点
- 圧縮したzipファイルは、導入場所の一つ上のディレクトリに圧縮済みというフォルダが作成されるのでそこに生成されます。
- 実行時に「発行元が確認できませんでした」とセキュリティ警告が表示されることがありますが、継続して大丈夫です。心配な場合はダウンロードしたファイルとshaハッシュが一致するか調べてから実行することをおすすめします。
- 利用は自己責任で...

## トラブルシューティング
### クリックしても実行されない場合
![](https://github.com/user-attachments/assets/cf448b3e-67f1-4b21-bd89-7a9db47db038)