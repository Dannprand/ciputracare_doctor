import 'package:ciputracare_doctor/core/widgets/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  testWidgets('ChatBubble menampilkan teks dan keterangan', (tester) async {
    await pumpThemed(tester, const ChatBubble(teks: 'Halo, Dok.', dariPengguna: false, keterangan: '07:13'));
    expect(find.text('Halo, Dok.'), findsOneWidget);
    expect(find.text('07:13'), findsOneWidget);
  });

  testWidgets('ChatBubble pengguna rata kanan, CipCare rata kiri', (tester) async {
    await pumpThemed(tester, const ChatBubble(teks: 'a', dariPengguna: true));
    expect(tester.widget<Align>(find.byType(Align).first).alignment, Alignment.centerRight);
    await pumpThemed(tester, const ChatBubble(teks: 'b', dariPengguna: false));
    expect(tester.widget<Align>(find.byType(Align).first).alignment, Alignment.centerLeft);
  });
}
