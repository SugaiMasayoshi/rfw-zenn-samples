/// 本来はサーバーから届く UI 定義。
///
/// 本番では .rfw のバイナリ形式で配信し、`decodeLibraryBlob` で読み込む。
/// ここでは仕組みを分かりやすくするため、テキスト形式のままアプリに持たせている。
const String counterRfwtxt = '''
import core.widgets;
import material;

widget root = Scaffold(
  appBar: AppBar(
    title: Text(text: data.title),
  ),
  body: Center(
    child: Column(
      mainAxisAlignment: "center",
      children: [
        Text(text: "ボタンを押した回数:"),
        Text(
          text: data.count,
          style: { fontSize: 48.0 },
        ),
        ElevatedButton(
          onPressed: event "increment" { step: 1 },
          child: Text(text: "+1"),
        ),
      ],
    ),
  ),
);
''';
