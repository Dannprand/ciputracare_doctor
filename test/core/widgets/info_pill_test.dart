import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers.dart';

void main() {
  testWidgets('menampilkan teks dan ikon; teks panjang dipotong, tidak meluber', (tester) async {
    await pumpThemed(
      tester,
      const SizedBox(
        width: 120,
        child: InfoPill(icon: Icons.schedule, teks: 'Shift pagi · 07.00–14.00 dan seterusnya'),
      ),
    );
    expect(find.byIcon(Icons.schedule), findsOneWidget);
    expect(find.textContaining('Shift pagi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tanpa ikon', (tester) async {
    await pumpThemed(tester, const InfoPill(teks: 'Bed 2', netral: true));
    expect(find.text('Bed 2'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
  });

  testWidgets('PageHeader menampilkan info sebagai teks berikon (bukan pil)', (tester) async {
    await pumpThemed(
      tester,
      const PageHeader(
        title: 'Beranda',
        info: [(icon: Icons.calendar_today_outlined, teks: 'Rabu, 28 Okt'), (icon: Icons.schedule, teks: 'Shift pagi')],
      ),
    );
    expect(find.byType(InfoPill), findsNothing);
    expect(find.text('Shift pagi'), findsOneWidget);
    expect(find.byIcon(Icons.schedule), findsOneWidget);
    expect(find.text('Rabu, 28 Okt'), findsOneWidget);
  });
}
