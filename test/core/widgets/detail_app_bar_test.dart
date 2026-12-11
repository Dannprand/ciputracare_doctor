import 'package:ciputracare_doctor/core/theme/app_theme.dart';
import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  Future<void> pasang(WidgetTester tester, {Widget? subtitle, PreferredSizeWidget? bottom}) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            appBar: const DetailAppBar(title: 'Beranda rincian'),
            body: TextButton(onPressed: () => context.push('/detail'), child: const Text('Buka')),
          ),
        ),
        GoRoute(
          path: '/detail',
          builder: (context, state) => Scaffold(
            appBar: DetailAppBar(title: 'Kajian awal', subtitle: subtitle, bottom: bottom),
            body: const SizedBox(),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(theme: buildAppTheme(), routerConfig: router));
    tester.takeException();
  }

  testWidgets('halaman akar: judul tampil tanpa tombol Kembali', (tester) async {
    await pasang(tester);
    expect(find.text('Beranda rincian'), findsOneWidget);
    expect(find.byTooltip('Kembali'), findsNothing);
  });

  testWidgets('halaman rincian: judul, keterangan, dan Kembali menutup halaman', (tester) async {
    await pasang(tester, subtitle: const Text('Kajian awal 1/6 · Pasien Dummy 2'));
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();
    tester.takeException();

    expect(find.text('Kajian awal'), findsOneWidget);
    expect(find.text('Kajian awal 1/6 · Pasien Dummy 2'), findsOneWidget);
    expect(find.byTooltip('Kembali'), findsOneWidget);
    // Target sentuh ≥ 44.
    expect(tester.getSize(find.byTooltip('Kembali')).shortestSide, greaterThanOrEqualTo(44));

    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();
    expect(find.text('Beranda rincian'), findsOneWidget);
  });

  testWidgets('bottom menambah tinggi bilah', (tester) async {
    await pasang(
      tester,
      bottom: const PreferredSize(preferredSize: Size.fromHeight(12), child: SizedBox(height: 12)),
    );
    const polos = DetailAppBar(title: 'x');
    final dengan = DetailAppBar(
      title: 'x',
      bottom: const PreferredSize(preferredSize: Size.fromHeight(12), child: SizedBox(height: 12)),
    );
    expect(dengan.preferredSize.height - polos.preferredSize.height, 12);
  });
}
