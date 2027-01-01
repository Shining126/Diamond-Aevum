import 'package:diamond_aevum/core/widgets/motion.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child, {bool still = false}) => MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: still),
        child: Center(child: child),
      ),
    );

double _pageOpacity(WidgetTester tester) => tester
    .widget<FadeTransition>(
      find.descendant(
        of: find.byType(TabTransitionStack),
        matching: find.byType(FadeTransition),
      ),
    )
    .opacity
    .value;

void main() {
  Widget stack(int index) => TabTransitionStack(
        index: index,
        children: const <Widget>[TextField(), Text('two')],
      );

  testWidgets('a new tab fades in and the old one keeps its state',
      (WidgetTester tester) async {
    Widget page(int i) => _app(Material(child: stack(i)));
    await tester.pumpWidget(page(0));
    expect(_pageOpacity(tester), 1);
    await tester.enterText(find.byType(TextField), 'kept');

    await tester.pumpWidget(page(1));
    await tester.pump(const Duration(milliseconds: 60));
    expect(_pageOpacity(tester), inExclusiveRange(0, 1));
    expect(tester.getTopLeft(find.text('two')).dx, greaterThan(0));
    await tester.pumpAndSettle();
    expect(_pageOpacity(tester), 1);
    expect(tester.getTopLeft(find.text('two')).dx, 0);

    await tester.pumpWidget(page(0));
    await tester.pumpAndSettle();
    expect(find.text('kept'), findsOneWidget);
  });

  testWidgets('with less motion the tab appears at once',
      (WidgetTester tester) async {
    Widget page(int i) => _app(Material(child: stack(i)), still: true);
    await tester.pumpWidget(page(0));
    await tester.pumpWidget(page(1));
    expect(_pageOpacity(tester), 1);
  });

  testWidgets('the highlight slides to the selected item',
      (WidgetTester tester) async {
    const BoxDecoration mark = BoxDecoration(color: Color(0xFF123456));
    Widget bar(int i) => _app(
          SizedBox(
            width: 300,
            height: 40,
            child: Stack(
              children: <Widget>[
                SlidingHighlight(index: i, count: 3, decoration: mark),
              ],
            ),
          ),
        );
    final Finder box = find.byWidgetPredicate(
      (Widget w) => w is DecoratedBox && w.decoration == mark,
    );
    await tester.pumpWidget(bar(0));
    final Rect start = tester.getRect(box);
    expect(start.size, const Size(100, 40));
    await tester.pumpWidget(bar(2));
    await tester.pump(const Duration(milliseconds: 60));
    expect(tester.getRect(box).left - start.left, inExclusiveRange(0, 200));
    await tester.pumpAndSettle();
    expect(tester.getRect(box).left - start.left, closeTo(200, 0.01));
  });

  testWidgets('a quick tap shrinks the button, acts once and returns',
      (WidgetTester tester) async {
    int taps = 0;
    await tester.pumpWidget(
      _app(
        PressScale(
          onTap: () => taps++,
          child: const SizedBox(width: 100, height: 40),
        ),
      ),
    );
    double scale() => tester
        .widget<ScaleTransition>(
          find.descendant(
            of: find.byType(PressScale),
            matching: find.byType(ScaleTransition),
          ),
        )
        .scale
        .value;
    await tester.tap(find.byType(PressScale));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(scale(), lessThan(1));
    await tester.pumpAndSettle();
    expect(scale(), 1);
    expect(taps, 1);
  });
}
