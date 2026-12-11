import 'package:intl/intl.dart';

/// Format tanggal/jam Indonesia. Locale `id_ID` diinisialisasi di `main`.

/// "28 Okt 2026 · 07:13"
String formatTanggalJam(DateTime t) => '${DateFormat('d MMM y', 'id_ID').format(t)} · ${DateFormat('HH:mm').format(t)}';

/// "Rabu, 28 Okt"
String formatHariTanggal(DateTime t) => DateFormat('EEEE, d MMM', 'id_ID').format(t);

/// "07:13"
String formatJam(DateTime t) => DateFormat('HH:mm').format(t);

/// "Pagi 07–14" → "Shift pagi · 07.00–14.00". Bentuk lain ditampilkan apa adanya.
String formatShift(String shift) {
  final m = RegExp(r'^(\S+)\s+(\d{1,2})(?:[.:](\d{2}))?\s*[–-]\s*(\d{1,2})(?:[.:](\d{2}))?$')
      .firstMatch(shift.trim());
  if (m == null) return 'Shift ${shift[0].toLowerCase()}${shift.substring(1)}';
  String jam(String h, String? mnt) => '${h.padLeft(2, '0')}.${mnt ?? '00'}';
  return 'Shift ${m[1]!.toLowerCase()} · ${jam(m[2]!, m[3])}–${jam(m[4]!, m[5])}';
}

/// "2026-10-28" → "28 Okt 2026" ([tahun] `false` → "28 Okt"). Bentuk lain dikembalikan apa adanya.
String formatTanggalIso(String iso, {bool tahun = true}) {
  final t = DateTime.tryParse(iso);
  return t == null ? iso : DateFormat(tahun ? 'd MMM y' : 'd MMM', 'id_ID').format(t);
}
