import 'package:flutter/material.dart';

import '../../data/models/header_pasien.dart';
import '../format/vital.dart';
import '../motion/app_motion.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';
import 'status_chip.dart';
import 'surface_card.dart';
import 'triage_tile.dart';
import 'value_text.dart';

/// Header pasien di semua tab halaman pasien: alergi, triage, EWS, ringkasan vital.
/// Ringkas secara default; "Detail" membuka semua vital + jam datang + penjamin.
class PatientHeader extends StatefulWidget {
  const PatientHeader({super.key, required this.header, this.terbuka = false});

  final HeaderPasien header;

  /// Kondisi awal (untuk pratinjau/test).
  final bool terbuka;

  @override
  State<PatientHeader> createState() => _PatientHeaderState();
}

class _PatientHeaderState extends State<PatientHeader> {
  late bool _terbuka = widget.terbuka;

  @override
  Widget build(BuildContext context) {
    final h = widget.header;
    final vital = h.vital;
    final abnormal = [
      for (final label in vital.abnormal)
        if (vital.nilai[label] != null) (label, vital.nilai[label]!),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.s4, 0, AppSpacing.s4, AppSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SurfaceCard(
            padding: const EdgeInsets.all(AppSpacing.s3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Informasi tambahan', style: context.teks.bodyStrong),
                const SizedBox(height: AppSpacing.s2),
                _alergi(h.alergi),
                if (h.triage != null || h.ews != null) ...[
                  const SizedBox(height: AppSpacing.s2),
                  Wrap(
                    spacing: AppSpacing.s2,
                    runSpacing: AppSpacing.s2,
                    children: [
                      if (h.triage case final triage?) StatusChip(triage, tone: triageTone(_angka(triage) ?? 5)),
                      if (h.ews case final ews?) StatusChip('EWS $ews', tone: _toneEws(ews)),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _barisRingkas(vital.jam, abnormal),
                AnimatedSize(
                  duration: AppMotion.kurangiGerak(context) ? Duration.zero : AppMotion.cepat,
                  alignment: Alignment.topCenter,
                  child: _terbuka ? _detail(h) : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Alergi selalu di baris sendiri selebar kartu: teks panjang turun baris utuh, tidak dipotong.
  Widget _alergi(String? alergi) {
    final ada = alergi != null && alergi.trim().isNotEmpty;
    if (!ada) return const Align(alignment: Alignment.centerLeft, child: StatusChip('Alergi tidak tercatat'));
    final c = context.warna;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3, vertical: AppSpacing.s2),
      decoration: BoxDecoration(color: c.dangerSoft, borderRadius: const BorderRadius.all(AppRadius.md)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s05),
            child: Icon(Icons.warning_amber_rounded, size: AppSize.iconSm, color: c.danger),
          ),
          const SizedBox(width: AppSpacing.s2),
          Expanded(
            child: Text(alergi, style: context.teks.bodyStrong.copyWith(color: c.danger)),
          ),
        ],
      ),
    );
  }

  Widget _barisRingkas(String jam, List<(String, String)> abnormal) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.s3, AppSpacing.s1, AppSpacing.s2, AppSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text('Vital · $jam', style: context.teks.caption)),
              TextButton(
                onPressed: () => setState(() => _terbuka = !_terbuka),
                style: TextButton.styleFrom(
                  minimumSize: const Size(0, AppSpacing.minTouch),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_terbuka ? 'Tutup' : 'Detail'),
                    Icon(_terbuka ? Icons.expand_less : Icons.expand_more, size: AppSize.iconSm + AppSpacing.s1),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.s1),
            child: abnormal.isEmpty
                ? Text('Dalam batas normal', style: context.teks.caption.copyWith(color: context.warna.ink))
                : Wrap(
                    spacing: AppSpacing.s2,
                    runSpacing: AppSpacing.s2,
                    children: [for (final (label, nilai) in abnormal) _tileAbnormal(label, nilai)],
                  ),
          ),
        ],
      ),
    );
  }

  /// Satu vital abnormal: satu pil utuh (tidak terpecah antar baris), warna + panah.
  Widget _tileAbnormal(String label, String nilai) {
    final status = statusVital(label, nilai, abnormal: true);
    final warna = status.warna(context.warna);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s3, vertical: AppSpacing.s1 + AppSpacing.s05),
      decoration: BoxDecoration(color: context.warna.surfaceSunken, borderRadius: const BorderRadius.all(AppRadius.sm)),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: [labelVital(label), nilai, ?status.arrow].join(' '),
              style: context.teks.bodyStrong.copyWith(color: warna),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detail(HeaderPasien h) {
    final entri = h.vital.nilai.entries.toList();
    const kolom = 2;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.s2, 0, AppSpacing.s2, AppSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < entri.length; i += kolom)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s3),
              child: Row(
                children: [
                  for (var j = i; j < i + kolom; j++)
                    Expanded(
                      child: j < entri.length
                          ? _selVital(entri[j].key, entri[j].value, h.vital.isAbnormal(entri[j].key))
                          : const SizedBox(),
                    ),
                ],
              ),
            ),
          Text('Datang ${h.datang} · ${h.penjamin}', style: context.teks.caption),
        ],
      ),
    );
  }

  Widget _selVital(String label, String nilai, bool abnormal) {
    return Column(
      children: [
        Text(labelVital(label), style: context.teks.caption),
        ValueText(nilai, status: statusVital(label, nilai, abnormal: abnormal)),
      ],
    );
  }

  /// NEWS2: 0–4 rendah, 5–6 sedang, ≥7 tinggi.
  static ChipTone _toneEws(int ews) => ews >= 7
      ? ChipTone.danger
      : ews >= 5
      ? ChipTone.warn
      : ChipTone.neutral;

  static int? _angka(String s) => int.tryParse(RegExp(r'\d+').firstMatch(s)?[0] ?? '');
}
