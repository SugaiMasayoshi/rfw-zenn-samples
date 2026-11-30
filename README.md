# rfw-zenn-samples

Zenn の記事「rfw入門」シリーズのサンプルコードです。
rfw は Flutter チームが公式に提供している Remote Flutter Widgets パッケージです。

| フォルダ | 内容 |
|---|---|
| `01_basic` | 通信なしで動くカウンターアプリ |

## 動作確認環境

- Flutter 3.50.1 stable
- Dart 3.14.0
- rfw 2.0.0

## 手元で動かす

プラットフォーム用のフォルダは含めていないので、最初に `flutter create .` で生成します。

```shell
cd 01_basic
flutter create . --platforms=web,windows
flutter pub get
flutter run -d chrome
```

テストだけなら `flutter create .` は不要です。

```shell
cd 01_basic
flutter test
```

## DartPad で動かす

`dartpad/` に、各サンプルの `pubspec.yaml` と `lib/` をまとめた tar.gz を置いています。
作り直すときは `./make_dartpad_archives.sh` を実行します。
