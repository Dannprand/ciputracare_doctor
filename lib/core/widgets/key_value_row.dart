import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Satu pasang "label · isi" sebaris: label di kiri (lebar tetap), isi di kanan dan turun baris utuh bila panjang.
/// Untuk rincian pendek (ruang, DPJP, penjamin). Isian panjang/berparagraf tetap pakai [InfoRow].
class KeyValueRow extends StatelessWidget {
  const KeyValueRow({super.key, required this.label, required this.value, this.data = false});

  /// Lebar kolom label.
  static const lebarLabel = AppSpacing.s8 * 3;

  final String label;
  final String value;

  /// Pakai huruf mono (No. RM, kode).
  final bool data;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: lebarLabel,
            child: Text(label, style: context.teks.caption),
          ),
          Expanded(child: Text(value.isEmpty ? '–' : value, style: data ? context.teks.data : context.teks.body)),
        ],
      ),
    );
  }
}
