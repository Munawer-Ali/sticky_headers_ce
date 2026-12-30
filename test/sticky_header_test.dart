import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sticky_headers_ce/sticky_headers.dart';

Widget _list({
  required double height,
  ScrollController? controller,
  bool overlap = false,
  double headerHeight = 50,
  double contentHeight = 400,
  bool reverse = false,
}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: height,
        child: ListView.builder(
          controller: controller,
          reverse: reverse,
          itemCount: 10,
          itemBuilder: (context, i) => StickyHeader(
            overlapHeaders: overlap,
            header: SizedBox(
              key: ValueKey('h$i'),
              height: headerHeight,
              child: Text('Header $i'),
            ),
            content: SizedBox(height: contentHeight),
          ),
        ),
      ),
    ),
  );
}

double _top(WidgetTester tester, String key) =>
    tester.getTopLeft(find.byKey(ValueKey(key))).dy;

void main() {
  testWidgets('header sticks to the top while its content scrolls',
      (tester) async {
    final controller = ScrollController();
    await tester.pumpWidget(_list(height: 600, controller: controller));
    controller.jumpTo(150);
    await tester.pump();
    expect(_top(tester, 'h0'), 0);
  });

  testWidgets('header is still stuck after the list is resized',
      (tester) async {
    final controller = ScrollController();
    await tester.pumpWidget(_list(height: 600, controller: controller));
    controller.jumpTo(150);
    await tester.pump();
    await tester.pumpWidget(_list(height: 300, controller: controller));
    await tester.pumpWidget(_list(height: 600, controller: controller));
    expect(_top(tester, 'h0'), 0);
  });

  testWidgets('jumping far down puts the right header at the top',
      (tester) async {
    final controller = ScrollController();
    await tester.pumpWidget(_list(height: 600, controller: controller));
    controller.jumpTo(450 * 5 + 120);
    await tester.pump();
    expect(_top(tester, 'h5'), 0);
  });

  testWidgets('fractional scroll offsets leave no gap above the header',
      (tester) async {
    final controller = ScrollController();
    await tester.pumpWidget(_list(height: 600, controller: controller));
    controller.jumpTo(150.3);
    await tester.pump();
    expect(_top(tester, 'h0'), 0);
  });

  testWidgets('header taller than content with overlapHeaders',
      (tester) async {
    await tester.pumpWidget(_list(
        height: 600, overlap: true, headerHeight: 80, contentHeight: 30));
    expect(tester.getSize(find.byType(StickyHeader).first).height, 80);
    expect(_top(tester, 'h1'), 80);
  });

  testWidgets('zero-height header does not report NaN', (tester) async {
    final amounts = <double>[];
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: ListView(children: [
        StickyHeader(
          header: const SizedBox.shrink(),
          content: const SizedBox(height: 100),
          callback: amounts.add,
        ),
      ]),
    ));
    expect(amounts, isNotEmpty);
    expect(amounts.any((a) => a.isNaN), isFalse);
  });

  testWidgets('header is optional (#8)', (tester) async {
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: ListView(
        children: [
          StickyHeader(
            header: const SizedBox(height: 40, child: Text('Monday')),
            content: const SizedBox(height: 100, child: Text('first')),
          ),
          StickyHeader(
            content: const SizedBox(height: 100, child: Text('second')),
          ),
        ],
      ),
    ));
    expect(tester.takeException(), isNull);
    expect(tester.getTopLeft(find.text('second')).dy, 140);
    expect(tester.getSize(find.byType(StickyHeader).last).height, 100);
  });
}
