import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:ciputracare_doctor/data/models/lab.dart';
import 'package:ciputracare_doctor/features/lab/hasil_lab_tab.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers.dart';

SurfaceCard _kartu(WidgetTester tester) => tester.widget<SurfaceCard>(find.byType(SurfaceCard));

void main() {
  testWidgets('nilai + waktu, selalu merah penuh, tanpa status konfirmasi', (tester) async {
    await pumpThemed(
      tester,
      const BannerKritis(
        kritis: NilaiKritis(item: 'Kalium', nilai: '6,8 mmol/L', waktu: '30 Okt 2026 · 07:30', flag: LabFlag.kritisTinggi),
      ),
    );
    expect(find.text('Kritis: Kalium 6,8 mmol/L'), findsOneWidget);
    expect(find.text('Lab 30 Okt 2026 · 07:30'), findsOneWidget);
    expect(find.textContaining('onfirmasi'), findsNothing);
    expect(_kartu(tester).tone, CardTone.dangerSolid);
  });

  testWidgets('tanpa waktu: hanya baris nilai', (tester) async {
    await pumpThemed(tester, const BannerKritis(kritis: NilaiKritis(item: 'Natrium', nilai: '118 mmol/L')));
    expect(find.text('Kritis: Natrium 118 mmol/L'), findsOneWidget);
    expect(find.textContaining('Lab'), findsNothing);
  });
}
