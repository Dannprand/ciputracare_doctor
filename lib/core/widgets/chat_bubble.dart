import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Gelembung obrolan. [dariPengguna] = rata kanan, latar brandSoft; selain itu rata kiri, kartu rata bergaris.
class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.teks, required this.dariPengguna, this.keterangan});

  final String teks;
  final bool dariPengguna;

  /// Mis. jam kirim, ditaruh di bawah teks.
  final String? keterangan;

  @override
  Widget build(BuildContext context) {
    final c = context.warna;
    final t = context.teks;
    final lebarMaks = MediaQuery.sizeOf(context).width * 0.8;
    return Align(
      alignment: dariPengguna ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: lebarMaks),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: dariPengguna ? c.brandSoft : c.surfaceRaised,
            border: Border.all(color: dariPengguna ? c.brandPastel : c.line, width: AppSize.strokeThin),
            borderRadius: BorderRadius.only(
              topLeft: AppRadius.lg,
              topRight: AppRadius.lg,
              bottomLeft: dariPengguna ? AppRadius.lg : AppRadius.sm,
              bottomRight: dariPengguna ? AppRadius.sm : AppRadius.lg,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3, vertical: AppSpacing.s3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(teks, style: t.body),
                if (keterangan != null) ...[
                  const SizedBox(height: AppSpacing.s1),
                  Text(keterangan!, style: t.caption),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
