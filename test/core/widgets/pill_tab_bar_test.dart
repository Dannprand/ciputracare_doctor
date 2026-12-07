import 'package:ciputracare_doctor/core/theme/app_theme.dart';
import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';


Widget _app({double skala = 1}) => MaterialApp(
  theme: buildAppTheme(),
  home: MediaQuery(
    data: MediaQueryData(textScaler: TextScaler.linear(skala)),
    child: DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Column(
          children: [
            const PillTabBar(labels: ['Satu', 'Dua', 'Tiga']),
            Expanded(
              child: TabBarView(
                children: [
                  for (final t in ['isi-1', 'isi-2', 'isi-3']) Text(t),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('ketuk segmen mengganti halaman', (tester) async {
    await tester.pumpWidget(_app());
    expect(find.text('isi-1'), findsOneWidget);
    await tester.tap(find.text('Tiga'));
    await tester.pumpAndSettle();
    expect(find.text('isi-3'), findsOneWidget);
  });

  testWidgets('geser halaman memindahkan segmen aktif', (tester) async {
    await tester.pumpWidget(_app());
    await tester.drag(find.byType(TabBarView), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('isi-2'), findsOneWidget);
    expect(DefaultTabController.of(tester.element(find.byType(PillTabBar))).index, 1);
  });

  testWidgets('tinggi segmen ≥ 40 dan bingkai membuat target ≥ 44', (tester) async {
    await tester.pumpWidget(_app());
    expect(tester.getSize(find.byType(PillTabBar)).height, greaterThanOrEqualTo(44));
  });

  testWidgets('huruf sangat besar: segmen bisa digeser, tanpa overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_app(skala: 2));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(tester.widget<TabBar>(find.byType(TabBar)).isScrollable, isTrue);
  });
}
