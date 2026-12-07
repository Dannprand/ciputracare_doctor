import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';

class ChatPesan {
  const ChatPesan({required this.teks, required this.dariDokter, required this.waktu});

  final String teks;
  final bool dariDokter;
  final DateTime waktu;
}

class ChatState {
  const ChatState({this.pesan = const [], this.mulai = false, this.mengetik = false});

  final List<ChatPesan> pesan;

  /// `false` = layar awal (model besar + tombol mulai); `true` = ruang obrolan.
  final bool mulai;

  /// CipCare sedang menyusun jawaban.
  final bool mengetik;

  ChatState copyWith({List<ChatPesan>? pesan, bool? mulai, bool? mengetik}) =>
      ChatState(pesan: pesan ?? this.pesan, mulai: mulai ?? this.mulai, mengetik: mengetik ?? this.mengetik);
}

final chatProvider = NotifierProvider<ChatController, ChatState>(ChatController.new);

/// Mulai pilihan awal di layar CipCare. [teks] dikirim sebagai pesan pertama.
typedef PilihanMulai = ({String label, String teks});

const pilihanMulai = <PilihanMulai>[
  (label: 'Ringkas pasien IGD', teks: 'Ringkas pasien IGD'),
  (label: 'Cek hasil lab kritis', teks: 'Cek hasil lab kritis'),
  (label: 'Tanya istilah atau kode ICD-10', teks: 'Tanya istilah atau kode ICD-10'),
  (label: 'Mulai obrolan baru', teks: 'Halo'),
];

class ChatController extends Notifier<ChatState> {
  @override
  ChatState build() => const ChatState();

  Future<void> kirim(String teks) async {
    final isi = teks.trim();
    if (isi.isEmpty || state.mengetik) return;
    state = state.copyWith(
      mulai: true,
      mengetik: true,
      pesan: [
        ...state.pesan,
        ChatPesan(teks: isi, dariDokter: true, waktu: DateTime.now()),
      ],
    );
    String jawaban;
    try {
      jawaban = await ref.read(chatRepositoryProvider).jawab(isi);
    } catch (_) {
      jawaban = 'Jawaban belum bisa dimuat. Periksa koneksi, lalu kirim ulang pertanyaan Anda.';
    }
    state = state.copyWith(
      mengetik: false,
      pesan: [
        ...state.pesan,
        ChatPesan(teks: jawaban, dariDokter: false, waktu: DateTime.now()),
      ],
    );
  }

  /// Kembali ke layar awal.
  void tutup() => state = const ChatState();
}
