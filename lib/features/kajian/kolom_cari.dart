import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';

/// Kolom cari nama, No. RM, atau No. registrasi di daftar pasien.
class KolomCari extends StatelessWidget {
  const KolomCari({super.key, required this.controller, required this.onChanged});

  final TextEditingController controller;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    // Console: kolom isian di panel putih bergaris 1px, sudut 6; fokus = garis navy 2px.
    final border = OutlineInputBorder(
      borderRadius: const BorderRadius.all(AppRadius.md),
      borderSide: BorderSide(color: context.warna.line, width: AppSize.strokeThin),
    );
    return TextField(
      controller: controller,
      onChanged: (_) => onChanged(),
      textInputAction: TextInputAction.search,
      style: context.teks.body,
      decoration: InputDecoration(
        filled: true,
        fillColor: context.warna.surfaceRaised,
        hintText: 'Cari nama, No. RM, atau No. registrasi',
        hintMaxLines: 2,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Hapus pencarian',
                icon: const Icon(Icons.close),
                onPressed: () {
                  controller.clear();
                  onChanged();
                },
              ),
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s3),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: context.warna.brand, width: AppSize.stroke),
        ),
      ),
    );
  }
}
