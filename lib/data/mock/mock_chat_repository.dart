import '../repositories/chat_repository.dart';

/// Jawaban contoh sampai API chatbot tersedia.
class MockChatRepository implements ChatRepository {
  @override
  Future<String> jawab(String pertanyaan) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    final q = pertanyaan.toLowerCase();
    if (q.contains('ringkas')) {
      return 'Pilih pasien dari daftar IGD, lalu saya ringkas keluhan utama, tanda vital terakhir, dan disposisinya. '
          'Sambungan ke data pasien belum aktif, jadi ini masih contoh jawaban.';
    }
    if (q.contains('lab')) {
      return 'Saya akan menampilkan hasil laboratorium yang kritis lebih dulu, lengkap dengan nilai rujukan. '
          'Sambungan ke data lab belum aktif, jadi ini masih contoh jawaban.';
    }
    if (q.contains('icd') || q.contains('istilah')) {
      return 'Sebutkan istilah atau diagnosis yang ingin dicari, misalnya "dispepsia" atau "ICD-10 demam berdarah". '
          'Saya jelaskan artinya dan kode yang paling dekat.';
    }
    if (q.contains('baru') || q.contains('halo') || q.contains('hai')) {
      return 'Halo, Dok. Saya CipCare. Tanyakan ringkasan pasien, hasil lab, atau arti sebuah istilah medis.';
    }
    return 'Saya belum tersambung ke layanan jawaban. Untuk sekarang saya hanya membalas dengan contoh.';
  }
}
