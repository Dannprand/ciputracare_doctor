import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pdfx/pdfx.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/providers.dart';

/// PDF hasil resmi satu order lab. Hanya dilihat di dalam aplikasi (FLAG_SECURE tetap aktif);
/// tidak ada unduh/bagikan, dan byte PDF hanya ada di memori selama layar terbuka.
class PdfHasilPage extends ConsumerWidget {
  const PdfHasilPage({super.key, required this.noReg, required this.noTrx});

  final String noReg;
  final String noTrx;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final arg = (noReg: noReg, noTrx: noTrx);
    final pdf = ref.watch(pdfHasilLabProvider(arg));

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        titleSpacing: context.canPop() ? 0 : AppSpacing.s4,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('PDF hasil lab', style: context.teks.title),
            Text(noTrx, style: context.teks.data.copyWith(color: context.warna.inkMuted)),
          ],
        ),
      ),
      body: AsyncBody(
        value: pdf,
        judulGalat: 'PDF belum tersedia',
        onRetry: () => ref.invalidate(pdfHasilLabProvider(arg)),
        builder: (bytes, _) => _Penampil(bytes: bytes),
      ),
    );
  }
}

class _Penampil extends StatefulWidget {
  const _Penampil({required this.bytes});

  final Uint8List bytes;

  @override
  State<_Penampil> createState() => _PenampilState();
}

class _PenampilState extends State<_Penampil> {
  late final _pdf = PdfControllerPinch(document: PdfDocument.openData(widget.bytes));

  @override
  void dispose() {
    _pdf.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PdfViewPinch(
      controller: _pdf,
      backgroundDecoration: BoxDecoration(color: context.warna.surfaceSunken),
      builders: PdfViewPinchBuilders<DefaultBuilderOptions>(
        options: const DefaultBuilderOptions(),
        documentLoaderBuilder: (_) => const Center(child: CircularProgressIndicator()),
        pageLoaderBuilder: (_) => const Center(child: CircularProgressIndicator()),
        errorBuilder: (_, _) => const EmptyState(icon: Icons.picture_as_pdf_outlined, title: 'PDF tidak dapat dibuka'),
      ),
    );
  }
}
