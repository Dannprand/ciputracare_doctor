import 'package:ciputracare_doctor/core/theme/app_colors.dart';
import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers.dart';

void main() {
  testWidgets('kartu baca-saja: tanpa efek tekan dan tanpa bayangan', (tester) async {
    await pumpThemed(tester, const SurfaceCard(child: Text('Isi')));
    expect(find.text('Isi'), findsOneWidget);
    expect(find.byType(InkWell), findsNothing);
    expect(find.byType(AnimatedScale), findsNothing);
    final material = tester.widget<Material>(
      find.descendant(of: find.byType(SurfaceCard), matching: find.byType(Material)),
    );
    expect(material.elevation, 0);
    expect(material.color, AppColors.terang.surfaceRaised);
  });

  testWidgets('onTap dipanggil; saat ditekan garis tepi menggelap, kartu tidak mengecil (Console)', (tester) async {
    var diketuk = 0;
    await pumpThemed(tester, SurfaceCard(onTap: () => diketuk++, child: const Text('Pasien')));

    Color tepi() => (tester
                .widget<Material>(find.descendant(of: find.byType(SurfaceCard), matching: find.byType(Material)))
                .shape! as RoundedRectangleBorder)
        .side
        .color;
    expect(find.byType(AnimatedScale), findsNothing);
    expect(tepi(), AppColors.terang.line);

    final gesture = await tester.startGesture(tester.getCenter(find.text('Pasien')));
    await tester.pump(const Duration(milliseconds: 150));
    expect(tepi(), AppColors.terang.lineStrong);

    await gesture.up();
    await tester.pump(const Duration(milliseconds: 150));
    expect(diketuk, 1);
    expect(tepi(), AppColors.terang.line);
  });
  testWidgets('nada kartu memakai warna status dari tema', (tester) async {
    await pumpThemed(
      tester,
      const Column(
        children: [
          SurfaceCard(tone: CardTone.danger, tegas: true, child: Text('Kritis')),
          SurfaceCard(tone: CardTone.warn, child: Text('Perhatian')),
        ],
      ),
    );
    Color? latar(String teks) => tester
        .widget<Material>(
          find.descendant(
            of: find.ancestor(of: find.text(teks), matching: find.byType(SurfaceCard)),
            matching: find.byType(Material),
          ),
        )
        .color;
    expect(latar('Kritis'), AppColors.terang.dangerSoft);
    expect(latar('Perhatian'), AppColors.terang.amberSoft);
  });
}
