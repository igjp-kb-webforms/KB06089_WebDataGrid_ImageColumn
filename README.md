# WebDataGrid 列に画像を表示する

WebDataGrid の列に画像を表示するサンプルです。
`TemplateDataField` の `ItemTemplate` に `asp:Image` を置き、データソースの `ImageUrl` 列の値を画像の URL に指定しています。

詳しい解説は、KB 記事「[WebDataGrid 列に画像を表示する](https://kb.jp.infragistics.com/?p=6089)」を参照してください。

## ポイント

- [WebForm1.aspx](KB6089-SampleApp1/WebForm1.aspx): `TemplateDataField` の `ItemTemplate` で、`asp:Image` の `ImageUrl` に `Eval("ImageUrl")` を指定しています。
- [WebForm1.aspx.cs](KB6089-SampleApp1/WebForm1.aspx.cs): 偶数行は `/Images/BlueStar.png`、奇数行は `/Images/RedStar.png` を `ImageUrl` に入れた `DataTable` を作っています。

## 実行方法

Visual Studio でソリューション `KB6089-SampleApp1.sln` を開いて実行してください。
ターゲットフレームワークは .NET Framework 4.8 です。Infragistics の ASP.NET コントロール (バージョン 19.1) がインストールされている必要があります。

作成時点の版のまま保存してあります。

## ライセンス

このリポジトリは Unlicense で公開されています。詳細は [LICENSE](LICENSE) を参照してください。
