import 'package:ciputracare_doctor/app/transisi.dart';
import 'package:ciputracare_doctor/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// Tab uji dengan state sendiri (hitungan) untuk membuktikan state tidak hilang saat pindah tab.
class _Hitung extends StatefulWidget {
  const _Hitung(this.nama);
  final String nama;
  @override
  State<_Hitung> createState() => _HitungState();
}

class _HitungState extends State<_Hitung> {
  int n = 0;
  @override
  Widget build(BuildContext context) =>
      TextButton(onPressed: () => setState(() => n++), child: Text('${widget.nama}:$n'));
}

Widget _wadah(int indeks, {bool kurangiGerak = false}) => MediaQuery(
  data: MediaQueryData(disableAnimations: kurangiGerak),
  child: Directionality(
    textDirection: TextDirection.ltr,
    child: WadahTabMemudar(indeks: indeks, children: const [_Hitung('A'), _Hitung('B'), _Hitung('C')]),
  ),
);

void main() {
  group('WadahTabMemudar', () {
    testWidgets('hanya tab aktif yang terlihat, tab lain tersembunyi tetapi hidup', (tester) async {
      await tester.pumpWidget(_wadah(0));
      expect(find.text('A:0'), findsOneWidget);
      expect(find.text('B:0'), findsNothing); // Offstage: tidak ditemukan sebagai widget terlihat
      expect(find.text('B:0', skipOffstage: false), findsOneWidget); // tetap terpasang
    });

    testWidgets('pindah tab: memudar silang, tab lama baru hilang setelah selesai', (tester) async {
      await tester.pumpWidget(_wadah(0));
      await tester.pumpWidget(_wadah(1));
      await tester.pump(AppMotion.cepat ~/ 2);
      // Di tengah animasi keduanya tampil: A memudar keluar, B memudar masuk.
      expect(find.text('A:0'), findsOneWidget);
      expect(find.text('B:0'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('A:0'), findsNothing);
      expect(find.text('B:0'), findsOneWidget);
    });

    testWidgets('state tab terjaga setelah pindah bolak-balik', (tester) async {
      await tester.pumpWidget(_wadah(0));
      await tester.tap(find.text('A:0'));
      await tester.pump();
      await tester.tap(find.text('A:1'));
      await tester.pump();
      expect(find.text('A:2'), findsOneWidget);

      await tester.pumpWidget(_wadah(2));
      await tester.pumpAndSettle();
      await tester.pumpWidget(_wadah(0));
      await tester.pumpAndSettle();
      expect(find.text('A:2'), findsOneWidget);
    });

    testWidgets('tab yang memudar keluar tidak menerima sentuhan', (tester) async {
      await tester.pumpWidget(_wadah(0));
      await tester.pumpWidget(_wadah(1));
      await tester.pump(AppMotion.cepat ~/ 3);
      await tester.tap(find.text('A:0'), warnIfMissed: false);
      await tester.pumpAndSettle();
      await tester.pumpWidget(_wadah(0));
      await tester.pumpAndSettle();
      expect(find.text('A:0'), findsOneWidget); // tidak bertambah
    });

    testWidgets('kurangi gerak: berpindah seketika tanpa memudar', (tester) async {
      await tester.pumpWidget(_wadah(0, kurangiGerak: true));
      await tester.pumpWidget(_wadah(1, kurangiGerak: true));
      await tester.pump();
      expect(find.text('A:0'), findsNothing);
      expect(find.text('B:0'), findsOneWidget);
    });

    testWidgets('pembaca layar hanya membaca tab aktif', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_wadah(1));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('B:0'), findsOneWidget);
      expect(find.bySemanticsLabel('A:0'), findsNothing);
      handle.dispose();
    });
  });

  group('halamanApp', () {
    Future<GoRouter> pasang(WidgetTester tester, {bool kurangiGerak = false}) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (c, s) => const Scaffold(body: Text('Daftar'))),
          GoRoute(
            path: '/rincian',
            pageBuilder: (c, s) => halamanApp(s.pageKey, const Scaffold(body: Text('Rincian'))),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(disableAnimations: kurangiGerak),
          child: MaterialApp.router(routerConfig: router),
        ),
      );
      return router;
    }

    testWidgets('halaman rincian masuk dengan fade + geser, lalu menetap di posisi akhir', (tester) async {
      final router = await pasang(tester);
      router.push('/rincian');
      await tester.pump();
      await tester.pump(AppMotion.halaman ~/ 4);
      final awal = tester.getTopLeft(find.text('Rincian')).dx;
      expect(awal, greaterThan(0)); // masih bergeser dari kanan
      final opasitas = tester.widget<FadeTransition>(
        find.ancestor(of: find.text('Rincian'), matching: find.byType(FadeTransition)).first,
      );
      expect(opasitas.opacity.value, lessThan(1));

      await tester.pumpAndSettle();
      expect(find.text('Rincian'), findsOneWidget);
      expect(tester.getTopLeft(find.text('Rincian')).dx, lessThan(awal));
    });

    testWidgets('kembali dari halaman rincian ke daftar', (tester) async {
      final router = await pasang(tester);
      router.push('/rincian');
      await tester.pumpAndSettle();
      router.pop();
      await tester.pumpAndSettle();
      expect(find.text('Rincian'), findsNothing);
      expect(find.text('Daftar'), findsOneWidget);
    });

    testWidgets('kurangi gerak: halaman langsung tampil tanpa animasi', (tester) async {
      final router = await pasang(tester, kurangiGerak: true);
      router.push('/rincian');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(find.text('Rincian'), findsOneWidget);
      final x = tester.getTopLeft(find.text('Rincian')).dx;
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text('Rincian')).dx, x); // sudah di tempat akhir
    });
  });
}
