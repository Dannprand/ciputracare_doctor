import 'dart:io';

import 'package:ciputracare_doctor/app/routes.dart';
import 'package:ciputracare_doctor/features/auth/auth_controller.dart';
import 'package:ciputracare_doctor/features/cipcare/widgets/cipcare_avatar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers.dart';

/// Huruf asli aplikasi: huruf bawaan test jauh lebih lebar sehingga hasil ukur menyesatkan.
Future<void> _muatHuruf() async {
  for (final (keluarga, awalan) in [
    ('HostGrotesk', 'HostGrotesk'),
    ('AtkinsonHyperlegibleMono', 'AtkinsonHyperlegibleMono'),
  ]) {
    final huruf = FontLoader(keluarga);
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (f.uri.pathSegments.last.startsWith(awalan) && f.path.endsWith('.ttf')) {
        huruf.addFont(f.readAsBytes().then(ByteData.sublistView));
      }
    }
    await huruf.load();
  }
}

/// Teks yang terpotong (melewati maxLines) pada layar yang sedang tampil.
List<String> _terpotong(WidgetTester tester) => [
  for (final p in tester.allRenderObjects.whereType<RenderParagraph>())
    // Halaman di luar layar belum ditata, jadi dilewati.
    if (!p.debugNeedsLayout && p.didExceedMaxLines) p.text.toPlainText(),
];

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID');
    await _muatHuruf();
  });
  setUp(rootBundle.clear);

  const noReg = 'EMR/20261028/00002';

  /// Layar masuk hanya tampil pada status sesinya; sesi masuk dialihkan ke Beranda.
  const layarSesi = {
    Routes.login: (AuthState(), 'Pakai akun MEDINFRAS Anda'),
    Routes.pin: (AuthState(status: AuthStatus.terkunci, dokter: dokterContoh, punyaPin: true), 'Masukkan PIN'),
    Routes.pinBuat: (AuthState(status: AuthStatus.masuk, dokter: dokterContoh, perluBuatPin: true), 'Buat PIN'),
  };
  for (final skala in [1.0, 1.4]) {
    for (final (nama, rute) in [
      ('masuk', Routes.login),
      ('PIN', Routes.pin),
      ('buat PIN', Routes.pinBuat),
      ('daftar IGD', Routes.igd),
      ('CipCare', Routes.cipcare),
      ('beranda', Routes.beranda),
      ('menu lab', Routes.lab),
      ('profil', Routes.profil),
      ('notifikasi', Routes.notifikasi),
      ('semua nilai lab', Routes.labHariIni(noReg)),
      ('order lab', Routes.labOrder(noReg, 'LAC/20261028/00023')),
      ('tren lab', Routes.labTren(noReg, 'GDS')),
      for (final t in PasienTab.values) ('detail pasien ${t.name}', Routes.pasien(noReg, tab: t)),
      for (var n = 1; n <= 6; n++) ('kajian bagian $n', Routes.kajian(noReg, n)),
    ]) {
      testWidgets('$nama di ponsel 360, huruf $skala x: tidak terpotong dan tidak meluap', (tester) async {
        layarPonsel(tester, lebar: 360);
        tester.platformDispatcher.textScaleFactorTestValue = skala;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        // `settle` membuang galat layout, jadi luapan ditangkap di sini.
        final luapan = <String>[];
        final asli = FlutterError.onError;
        FlutterError.onError = (d) {
          if (d.exceptionAsString().contains('overflowed')) luapan.add(d.exceptionAsString());
        };
        try {
          await pumpApp(
            tester,
            auth: layarSesi[rute]?.$1 ?? sesiMasuk,
            initial: rute,
            overrides: [cipcareModelProvider.overrideWithValue((_) => const SizedBox.expand())],
          );
        } finally {
          FlutterError.onError = asli;
        }

        if (layarSesi[rute] case (_, final teks)) expect(find.text(teks), findsOneWidget);
        expect(_terpotong(tester), isEmpty);
        expect(luapan, isEmpty);
      });
    }
  }
}
