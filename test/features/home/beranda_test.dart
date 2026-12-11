import 'package:ciputracare_doctor/data/local/key_value_store.dart';
import 'package:ciputracare_doctor/data/models/beranda.dart';
import 'package:ciputracare_doctor/data/models/dokter.dart';
import 'package:ciputracare_doctor/data/providers.dart';
import 'package:ciputracare_doctor/data/repositories/beranda_repository.dart';
import 'package:ciputracare_doctor/features/home/beranda_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(rootBundle.clear);

  group('teks header', () {
    const dokter = Dokter(nama: 'Dokter Dummy IT', kode: 'D0412', unit: 'IGD', shift: 'Pagi 07–14');

    test('sapaan mengikuti jam, nama depan saja', () {
      expect(judulSapaan(DateTime(2026, 10, 28, 7), dokter), 'Selamat pagi, Dokter Dummy');
      expect(judulSapaan(DateTime(2026, 10, 28, 13), dokter), 'Selamat siang, Dokter Dummy');
      expect(judulSapaan(DateTime(2026, 10, 28, 16), dokter), 'Selamat sore, Dokter Dummy');
      expect(judulSapaan(DateTime(2026, 10, 28, 22), dokter), 'Selamat malam, Dokter Dummy');
      expect(judulSapaan(DateTime(2026, 10, 28, 7), null), 'Selamat pagi');
    });

    test('chip hari-tanggal dan shift', () {
      expect(infoShift(DateTime(2026, 10, 28), dokter).map((i) => i.teks), [
        'Rabu, 28 Okt',
        'Shift pagi · 07.00–14.00',
      ]);
      expect(infoShift(DateTime(2026, 10, 28), null).map((i) => i.teks), ['Rabu, 28 Okt']);
    });

    test('format shift: jam Indonesia, bentuk lain apa adanya', () {
      expect(formatShift('Malam 21–7'), 'Shift malam · 21.00–07.00');
      expect(formatShift('Siang 14.30-21.00'), 'Shift siang · 14.30–21.00');
      expect(formatShift('On call'), 'Shift on call');
    });
  });

  test('ringkasan mock: angka, urutan perhatian', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final r = await c.read(berandaRepositoryProvider).getRingkasan();

    // Hanya pasien dokter: Pasien Dummy 3 (pasien dokter lain, kajian belum diisi) tidak ikut.
    expect(r.pasienSaya, 3);
    expect(r.pasienIgd, 3);
    expect(r.labSelesai, 2);
    expect(r.labDiproses, 2);
    expect(r.perhatian.map((p) => p.jenis), [
      JenisPerhatian.nilaiKritis,
      JenisPerhatian.cpptBelumDiverifikasi,
    ]);
    expect(r.perhatian.first.keterangan, 'Bed 2 · GDS 452 mg/dL');
    expect(r.perhatian[1].keterangan, 'Pasien Dummy 2 · Perawat Dummy 1 · 07:30');
  });

  testWidgets('Beranda menampilkan perhatian dan angka; tanpa serah terima dan tombol aksi', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk);

    expect(find.text('Perlu perhatian'), findsOneWidget);
    expect(find.text('Perlu tindakan'), findsNothing);
    expect(find.text('Nilai kritis · Pasien Dummy 2'), findsOneWidget);
    expect(find.text('Kajian dokter belum diisi'), findsNothing);
    expect(find.text('Catatan belum diverifikasi'), findsOneWidget);
    expect(find.text('3 di IGD'), findsOneWidget);
    expect(find.textContaining('dari 3 pasien IGD'), findsNothing);
    expect(find.text('Lab diproses'), findsOneWidget);
    expect(find.textContaining('Serah terima'), findsNothing);
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('nilai kritis membuka pasien di tab Hasil lab', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk);
    await tester.tap(find.text('Nilai kritis · Pasien Dummy 2'));
    await settle(tester);
    expect(find.text('Order hari ini'), findsOneWidget);
  });

  testWidgets('kartu "Pasien saya" membuka daftar semua pasien dokter (semua unit)', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk);
    await tester.tap(find.text('Pasien saya'));
    await settle(tester);
    expect(find.text('kunjungan berjalan di semua unit'), findsOneWidget);
    expect(find.text('Pasien Dummy 5'), findsOneWidget);
  });

  testWidgets('"Jadwal operasi saya" membuka jadwal operasi', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk);
    await tester.tap(find.text('Jadwal operasi saya'));
    await settle(tester);
    expect(find.text('Operasi terjadwal'), findsOneWidget);
    expect(find.text('Pasien Dummy 4'), findsOneWidget);
  });

  testWidgets('galat memuat → keadaan kosong dengan Coba lagi', (tester) async {
    final repo = _RepoGagal();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          berandaRepositoryProvider.overrideWithValue(repo),
          keyValueStoreProvider.overrideWithValue(MemoryKeyValueStore()),
        ],
        child: const MaterialApp(home: BerandaPage()),
      ),
    );
    await settle(tester);
    expect(find.text('Gagal memuat beranda'), findsOneWidget);
    await tester.tap(find.text('Coba Lagi'));
    await settle(tester);
    expect(repo.dipanggil, 2);
  });
}

class _RepoGagal implements BerandaRepository {
  int dipanggil = 0;

  @override
  Future<RingkasanBeranda> getRingkasan() async {
    dipanggil++;
    throw Exception('jaringan');
  }
}
