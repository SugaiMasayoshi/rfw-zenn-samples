import 'package:material_ui/material_ui.dart';
import 'package:rfw/formats.dart' show parseLibraryFile;
import 'package:rfw/rfw.dart';

import 'remote/counter_rfwtxt.dart';

/// rfw で描画するカウンター画面。
///
/// 見た目は [counterRfwtxt] が決め、
/// ボタンを押したときの処理はアプリ側の [RemoteWidget.onEvent] で書く。
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  static const LibraryName coreName = LibraryName(<String>['core', 'widgets']);
  static const LibraryName materialName = LibraryName(<String>['material']);
  static const LibraryName mainName = LibraryName(<String>['main']);

  final Runtime _runtime = Runtime();
  final DynamicContent _data = DynamicContent();
  int _count = 0;

  @override
  void initState() {
    super.initState();
    // ローカルウィジェットライブラリを登録する。
    // UI 定義に書いた Text や Column を、本物の Flutter のウィジェットに変換する対応表。
    _runtime.update(coreName, createCoreWidgets());
    _runtime.update(materialName, createMaterialWidgets());
    // リモートウィジェットライブラリ、つまり UI 定義を登録する
    _runtime.update(mainName, parseLibraryFile(counterRfwtxt));
    // UI に表示するデータ
    _data.update('title', 'rfw カウンター');
    _data.update('count', '$_count');
  }

  @override
  void dispose() {
    _runtime.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RemoteWidget(
      runtime: _runtime,
      data: _data,
      widget: const FullyQualifiedWidgetName(mainName, 'root'),
      // UI 定義の `event "increment" { step: 1 }` が発火すると呼ばれる
      onEvent: (String name, DynamicMap arguments) {
        debugPrint('event: $name, arguments: $arguments');
        if (name == 'increment') {
          _count += arguments['step']! as int;
          _data.update('count', '$_count');
        }
      },
    );
  }
}
