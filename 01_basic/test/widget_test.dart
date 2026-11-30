import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rfw/formats.dart' show parseLibraryFile;
import 'package:rfw/rfw.dart';

import 'package:rfw_basic/main.dart';

void main() {
  testWidgets('rfw のカウンターが表示され、タップで増える', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('rfw カウンター'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('検証: Text に int を渡すとどうなるか', (WidgetTester tester) async {
    final runtime = Runtime()
      ..update(const LibraryName(['core', 'widgets']), createCoreWidgets())
      ..update(const LibraryName(['main']), parseLibraryFile('''
        import core.widgets;
        widget root = Text(text: data.count, textDirection: "ltr");
      '''));
    final data = DynamicContent()..update('count', 0);
    await tester.pumpWidget(RemoteWidget(
      runtime: runtime,
      data: data,
      widget: const FullyQualifiedWidgetName(LibraryName(['main']), 'root'),
    ));
    final text = tester.widget<Text>(find.byType(Text));
    // ignore: avoid_print
    print('int を渡したときの Text.data = "${text.data}"');
  });

  testWidgets('検証: import を書き忘れるとどうなるか', (WidgetTester tester) async {
    final runtime = Runtime()
      ..update(const LibraryName(['core', 'widgets']), createCoreWidgets())
      ..update(const LibraryName(['main']), parseLibraryFile('''
        widget root = Text(text: "hello", textDirection: "ltr");
      '''));
    await tester.pumpWidget(RemoteWidget(
      runtime: runtime,
      data: DynamicContent(),
      widget: const FullyQualifiedWidgetName(LibraryName(['main']), 'root'),
    ));
    // 例外ではなく ErrorWidget が描画され、エラーが報告される
    expect(tester.takeException(), 'Could not find remote widget named Text in main.');
    expect(find.byType(ErrorWidget), findsOneWidget);
  });

  testWidgets('検証: fontSize に int の 48 と double の 48.0 を渡す', (WidgetTester tester) async {
    final runtime = Runtime()
      ..update(const LibraryName(['core', 'widgets']), createCoreWidgets())
      ..update(const LibraryName(['main']), parseLibraryFile('''
        import core.widgets;
        widget root = Column(children: [
          Text(text: "int", textDirection: "ltr", style: { fontSize: 48 }),
          Text(text: "double", textDirection: "ltr", style: { fontSize: 48.0 }),
        ]);
      '''));
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: RemoteWidget(
        runtime: runtime,
        data: DynamicContent(),
        widget: const FullyQualifiedWidgetName(LibraryName(['main']), 'root'),
      ),
    ));
    final intText = tester.widget<Text>(find.text('int'));
    final doubleText = tester.widget<Text>(find.text('double'));
    // ignore: avoid_print
    print('int: ${intText.style?.fontSize}, double: ${doubleText.style?.fontSize}');
  });

  test('検証: 構文エラーのメッセージ', () {
    try {
      parseLibraryFile('''
        import core.widgets;
        widget root = Text(text: "hello"
      ''');
    } catch (e) {
      // ignore: avoid_print
      print('構文エラー: ${e.runtimeType}: $e');
    }
  });
}
