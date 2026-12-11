import 'package:ciputracare_doctor/app/routes.dart';
import 'package:ciputracare_doctor/data/models/pulang.dart';
import 'package:ciputracare_doctor/data/providers.dart';
import 'package:ciputracare_doctor/data/repositories/repository_exception.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers.dart';

const noReg = 'EMR/20261028/00002';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(rootBundle.clear);

  void layarPonsel(WidgetTester tester) {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  /// Seluruh isi tab terlihat tanpa menggulir.
  void layarTinggi(WidgetTester tester) {
    tester.view.physicalSize = const Size(400, 3600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('status disposisi ditampilkan; tanpa pilihan & tombol proses', (tester) async {
    layarPonsel(tester);
    await pumpApp(
      tester,
      auth: sesiMasuk,
      initial: Routes.pasien(noReg, tab: PasienTab.disposisi),
    );

    expect(find.text('Status disposisi'), findsOneWidget);
    expect(find.text('Belum diproses'), findsOneWidget);
    expect(find.text('2 pemeriksaan lab masih diproses'), findsOneWidget);
    expect(find.text('Pengantar rawat inap'), findsOneWidget);
    expect(find.text('6 West · kelas 1'), findsOneWidget);
    expect(find.text('Dokter Dummy IT 2, Sp.PD'), findsOneWidget);
    expect(find.text('Admedika · aktif'), findsOneWidget);
    expect(find.text('Dehidrasi, hipokalemia, AKI'), findsOneWidget);
    expect(find.text('E87.6'), findsOneWidget);
    expect(find.text('Hipokalemia'), findsOneWidget);

    expect(find.textContaining('Proses disposisi'), findsNothing);
    expect(find.byType(ChoiceChip), findsNothing);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('"Lihat" membuka tab Hasil lab', (tester) async {
    layarPonsel(tester);
    await pumpApp(
      tester,
      auth: sesiMasuk,
      initial: Routes.pasien(noReg, tab: PasienTab.disposisi),
    );
    await tester.tap(find.text('Lihat'));
    await settle(tester);
    expect(find.text('Order hari ini'), findsOneWidget);
  });

  testWidgets('data pulang: perpindahan, ringkasan kunjungan, tanda vital', (tester) async {
    layarTinggi(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.pasien(noReg, tab: PasienTab.disposisi));
    expect(find.text('Perpindahan'), findsOneWidget);
    expect(find.text('Masuk'), findsWidgets);
    expect(find.text('IGD · Bed 2'), findsOneWidget);
    expect(find.text('Ringkasan kunjungan'), findsOneWidget);
    expect(find.text('148–156 · 152'), findsOneWidget);
    // Hendra belum punya resume / rencana pulang: bagiannya tidak ditampilkan.
    expect(find.text('Resume medis'), findsNothing);
    expect(find.text('Rencana pulang'), findsNothing);
  });

  testWidgets('resume medis dan rencana pulang tampil bila ada', (tester) async {
    layarTinggi(tester);
    await pumpApp(
      tester,
      auth: sesiMasuk,
      initial: Routes.pasien(noReg, tab: PasienTab.disposisi),
      overrides: [
        pulangProvider(noReg).overrideWith(
          (ref) async => const DataPulang(
            rencanaPulang: RencanaPulang(tanggal: '31 Okt 2026 · 10:00'),
            resume: ResumeMedis(status: 'Draf', oleh: 'Dokter Dummy IT 2', isi: [IsiResume(judul: 'Diagnosis', teks: 'AKI')]),
            episode: EpisodeRawat(masuk: '28 Okt 2026 · 07:12'),
          ),
        ),
      ],
    );
    expect(find.text('31 Okt 2026 · 10:00'), findsOneWidget);
    expect(find.text('Draf'), findsOneWidget);
    expect(find.text('AKI'), findsOneWidget);
    expect(find.text('Belum ada perpindahan'), findsOneWidget);
  });

  testWidgets('data pulang gagal dimuat tidak menutupi status disposisi', (tester) async {
    layarTinggi(tester);
    await pumpApp(
      tester,
      auth: sesiMasuk,
      initial: Routes.pasien(noReg, tab: PasienTab.disposisi),
      overrides: [pulangProvider(noReg).overrideWith((ref) => throw const GalatServer('Database tidak terjangkau.'))],
    );
    expect(find.text('Status disposisi'), findsOneWidget);
    expect(find.text('Database tidak terjangkau.'), findsOneWidget);
  });
}
