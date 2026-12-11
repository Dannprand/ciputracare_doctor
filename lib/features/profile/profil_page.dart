import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/tab_page_header.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/dokter.dart';
import '../../data/providers.dart';
import '../auth/auth_controller.dart';
import '../home/beranda_page.dart' show BarisJadwalOperasi;
import 'preferensi.dart';

const _versi = 'v1.0';

/// Profil dokter + pengaturan lokal (biometrik, notifikasi, PIN) + Keluar.
class ProfilPage extends ConsumerWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final dokter = auth.dokter ?? ref.watch(dokterProvider).valueOrNull;
    final pref = ref.watch(preferensiProvider);
    final bioTersedia = ref.watch(biometrikTersediaProvider).valueOrNull ?? false;

    return Scaffold(
      backgroundColor: context.warna.canvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const TabPageHeader(title: 'Profil'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s2, AppSpacing.s4, AppSpacing.s6),
              children: [
                if (dokter != null) _KartuDokter(dokter),
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Jadwal'),
                const SizedBox(height: AppSpacing.s3),
                const ListCard(children: [BarisJadwalOperasi()]),
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Keamanan'),
                const SizedBox(height: AppSpacing.s3),
                ListCard(
                  children: [
                    _Saklar(
                      ikon: Icons.fingerprint_rounded,
                      aksen: context.warna.brand,
                      latar: context.warna.brandSoft,
                      judul: 'Masuk dengan biometrik',
                      keterangan: !auth.punyaPin
                          ? 'Aktifkan "Ingat perangkat" saat masuk untuk memakai PIN & biometrik'
                          : bioTersedia
                          ? 'Sidik jari atau wajah'
                          : 'Perangkat ini tidak mendukung biometrik',
                      nilai: auth.biometrik,
                      onChanged: auth.punyaPin && bioTersedia
                          ? (v) async {
                              final ok = await ref.read(authControllerProvider.notifier).aturBiometrik(v);
                              if (!ok && context.mounted) {
                                ScaffoldMessenger.of(
                                  context,
                                ).showSnackBar(const SnackBar(content: Text('Biometrik tidak dapat diaktifkan.')));
                              }
                            }
                          : null,
                    ),
                    if (auth.punyaPin)
                      ListCardItem(
                        leading: IconTile(
                          icon: Icons.lock_reset_rounded,
                          color: context.warna.brand,
                          background: context.warna.brandSoft,
                        ),
                        title: 'Ubah PIN',
                        subtitle: 'PIN hanya tersimpan di perangkat ini',
                        onTap: ref.read(authControllerProvider.notifier).mulaiUbahPin,
                      ),
                    if (ref.watch(useMockProvider))
                      _Saklar(
                        ikon: Icons.screenshot_outlined,
                        aksen: context.warna.brand,
                        latar: context.warna.brandSoft,
                        judul: 'Izinkan screenshot',
                        keterangan: 'Khusus mode demo berisi data dummy',
                        nilai: ref.watch(izinScreenshotProvider),
                        onChanged: ref.read(izinScreenshotProvider.notifier).atur,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Pemberitahuan'),
                const SizedBox(height: AppSpacing.s3),
                ListCard(
                  children: [
                    _Saklar(
                      ikon: Icons.science_outlined,
                      aksen: context.warna.amber,
                      latar: context.warna.amberSoft,
                      judul: 'Hasil lab di luar rujukan',
                      keterangan: 'Notifikasi segera',
                      nilai: pref.notifLab,
                      onChanged: ref.read(preferensiProvider.notifier).aturNotifLab,
                    ),
                    _Saklar(
                      ikon: Icons.person_add_alt_1_outlined,
                      aksen: context.warna.brand,
                      latar: context.warna.brandSoft,
                      judul: 'Pasien baru',
                      keterangan: 'Bunyi dan getar',
                      nilai: pref.notifPasienBaru,
                      onChanged: ref.read(preferensiProvider.notifier).aturNotifPasienBaru,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Tampilan'),
                const SizedBox(height: AppSpacing.s3),
                ListCard(
                  children: [
                    ListCardItem(
                      leading: IconTile(
                        icon: Icons.palette_outlined,
                        color: context.warna.brand,
                        background: context.warna.brandSoft,
                      ),
                      title: 'Tema',
                      trailing: _TemaProfil(
                        mode: ref.watch(temaProvider),
                        onChanged: ref.read(temaProvider.notifier).atur,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                SizedBox(
                  height: AppSize.button,
                  child: FilledButton.tonal(
                    onPressed: () => _keluar(context, ref),
                    style: FilledButton.styleFrom(
                      backgroundColor: context.warna.surfaceRaised,
                      foregroundColor: context.warna.danger,
                      side: BorderSide(color: context.warna.line),
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(AppRadius.md)),
                    ),
                    child: const Text('Keluar'),
                  ),
                ),
                const SizedBox(height: AppSpacing.s4),
                Text('CiputraCare Doctor $_versi', style: context.teks.small, textAlign: TextAlign.center),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _keluar(BuildContext context, WidgetRef ref) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar?'),
        content: const Text('Token, PIN, dan data sementara di perangkat ini akan dihapus.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: context.warna.danger),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
    if (ya == true) await ref.read(authControllerProvider.notifier).keluar();
  }
}

class _KartuDokter extends StatelessWidget {
  const _KartuDokter(this.dokter);

  final Dokter dokter;

  @override
  Widget build(BuildContext context) {
    final kata = dokter.nama.split(' ').where((k) => k.isNotEmpty && !k.endsWith('.')).toList();
    final inisial = kata.take(2).map((k) => k[0].toUpperCase()).join();
    final shift = dokter.shift;
    final warna = context.warna;
    final teks = context.teks.caption;
    return HeroSurface(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: CircleAvatar(
              radius: AppSize.button / 2,
              backgroundColor: warna.surfaceSunken,
              child: Text(inisial, style: context.teks.title),
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dokter.nama, style: context.teks.display),
                const SizedBox(height: AppSpacing.s1),
                Text.rich(
                  TextSpan(
                    style: teks,
                    children: [
                      TextSpan(text: 'Dokter ${dokter.unit} · kode '),
                      TextSpan(
                        text: dokter.kode,
                        style: context.teks.data,
                      ),
                    ],
                  ),
                ),
                if (shift != null && shift.isNotEmpty)
                  Text('Shift ${shift[0].toLowerCase()}${shift.substring(1)}', style: teks),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TemaProfil extends StatelessWidget {
  const _TemaProfil({required this.mode, required this.onChanged});

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Container(
      decoration: BoxDecoration(color: warna.surfaceSunken, borderRadius: const BorderRadius.all(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TombolTema(
            ikon: Icons.light_mode_outlined,
            label: 'Tema terang',
            terpilih: mode == ThemeMode.light,
            onTap: () => onChanged(ThemeMode.light),
          ),
          _TombolTema(
            ikon: Icons.dark_mode_outlined,
            label: 'Tema gelap',
            terpilih: mode == ThemeMode.dark,
            onTap: () => onChanged(ThemeMode.dark),
          ),
        ],
      ),
    );
  }
}

class _TombolTema extends StatelessWidget {
  const _TombolTema({required this.ikon, required this.label, required this.terpilih, required this.onTap});

  final IconData ikon;
  final String label;
  final bool terpilih;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return Semantics(
      button: true,
      label: label,
      selected: terpilih,
      child: IconButton(
        tooltip: label,
        onPressed: onTap,
        constraints: const BoxConstraints.tightFor(width: AppSpacing.minTouch, height: AppSpacing.minTouch),
        padding: EdgeInsets.zero,
        style: IconButton.styleFrom(
          backgroundColor: terpilih ? warna.brand : Colors.transparent,
          foregroundColor: terpilih ? warna.onBrand : warna.inkMuted,
        ),
        icon: Icon(ikon, size: AppSize.iconSm),
      ),
    );
  }
}

class _Saklar extends StatelessWidget {
  const _Saklar({
    required this.ikon,
    required this.aksen,
    required this.latar,
    required this.judul,
    required this.keterangan,
    required this.nilai,
    required this.onChanged,
  });

  final IconData ikon;
  final Color aksen;
  final Color latar;
  final String judul;
  final String keterangan;
  final bool nilai;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: ListCardItem(
        leading: IconTile(icon: ikon, color: aksen, background: latar),
        title: judul,
        subtitle: keterangan,
        trailing: Switch(value: nilai, onChanged: onChanged),
      ),
    );
  }
}
