import 'package:diamond_aevum/core/widgets/empty_figures.dart';
import 'package:diamond_aevum/core/widgets/line_figure.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const List<LineFigure> figures = <LineFigure>[
    EmptyTillFigure(),
    EmptyYearFigure(),
    EmptyDrawersFigure(),
  ];

  test('a point on the ground is found again from the screen', () {
    final LineCamera c = const EmptyTillFigure().camera;
    final Offset p = c.ground(c.at(12, 34, 5), 5);
    expect(p.dx, closeTo(12, 1e-6));
    expect(p.dy, closeTo(34, 1e-6));
  });

  test('every part can be touched, and is the one that moves most', () {
    for (final LineFigure f in figures) {
      final Set<int> found = <int>{
        for (double x = 0; x < 400; x += 4)
          for (double y = 0; y < 320; y += 4) ?f.hit(Offset(x, y)),
      };
      expect(found, hasLength(f.rest.length), reason: '${f.runtimeType}');
      expect(f.hit(const Offset(2, 2)), isNull);
      for (final int i in found) {
        expect(f.answer(i), hasLength(f.rest.length));
      }
    }
  });

  for (final LineFigure f in figures) {
    testWidgets('${f.runtimeType} answers, comes back and then stands still', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: LineFigureView(figure: f, ground: Colors.white),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final Offset part = <Offset>[
        for (double x = 0; x < 400; x += 10)
          for (double y = 0; y < 320; y += 10) Offset(x, y),
      ].firstWhere((Offset p) => f.hit(p) == 0);
      // 170 high: the 320 of the figure are scaled to fit.
      await tester.tapAt(
        tester.getCenter(find.byType(LineFigureView)) +
            (part - const Offset(200, 160)) * 170 / 320,
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.binding.hasScheduledFrame, isTrue);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(tester.binding.hasScheduledFrame, isFalse);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('with reduced motion it is already in place', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: LineFigureView(
            figure: EmptyYearFigure(),
            ground: Colors.white,
          ),
        ),
      ),
    );
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
