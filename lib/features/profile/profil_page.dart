import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter/services.dart';
=======
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/widgets.dart';
import '../../data/models/dokter.dart';
import '../../data/providers.dart';
import '../auth/auth_controller.dart';
import '../notif/notif_providers.dart';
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
    final belumDibaca = ref.watch(jumlahBelumDibacaProvider);
    final bioTersedia = ref.watch(biometrikTersediaProvider).valueOrNull ?? false;

    return Scaffold(
      backgroundColor: context.warna.canvas,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
<<<<<<< HEAD
          _HeaderProfil(belumDibaca: belumDibaca),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
              children: [
                if (dokter != null) _KartuDokter(dokter),
                const SizedBox(height: AppSpacing.s4),
                const SectionTitle('Keamanan'),
                const SizedBox(height: AppSpacing.s2),
=======
          TabPageHeader(title: 'Profil', subtitle: [?dokter?.nama, ?dokter?.unit].join(' · ')),
          Expanded(
            child: ListView(
              padding: AppSpacing.tabBody,
              children: [
                if (dokter != null) _KartuDokter(dokter),
                const SizedBox(height: AppSpacing.s4),
                ListCard(
                  children: [
                    ListCardItem(
                      leading: Icon(Icons.notifications_none, color: context.warna.goldStrong),
                      title: 'Notifikasi',
                      subtitle: belum == 0 ? 'Semua sudah dibaca' : '$belum belum dibaca',
                      onTap: () => context.push(Routes.notifikasi),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                const SectionTitle('Keamanan dan pemberitahuan'),
                const SizedBox(height: AppSpacing.s3),
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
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
<<<<<<< HEAD
=======
                    _Saklar(
                      judul: 'Hasil lab di luar rujukan',
                      keterangan: 'Notifikasi segera',
                      nilai: pref.notifLab,
                      onChanged: ref.read(preferensiProvider.notifier).aturNotifLab,
                    ),
                    _Saklar(
                      judul: 'Pasien baru triage 1–2',
                      keterangan: 'Bunyi dan getar',
                      nilai: pref.notifPasienBaru,
                      onChanged: ref.read(preferensiProvider.notifier).aturNotifPasienBaru,
                    ),
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
                    if (auth.punyaPin)
                      ListCardItem(
                        leading: _IkonProfil(
                          ikon: Icons.lock_reset_rounded,
                          aksen: context.warna.brand,
                          latar: context.warna.brandSoft,
                        ),
                        title: 'Ubah PIN',
                        subtitle: 'PIN hanya tersimpan di perangkat ini',
                        onTap: ref.read(authControllerProvider.notifier).mulaiUbahPin,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s4),
                const SectionTitle('Pemberitahuan'),
                const SizedBox(height: AppSpacing.s2),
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
                      aksen: context.warna.teal,
                      latar: context.warna.tealSoft,
                      judul: 'Pasien baru',
                      keterangan: 'Bunyi dan getar',
                      nilai: pref.notifPasienBaru,
                      onChanged: ref.read(preferensiProvider.notifier).aturNotifPasienBaru,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s3),
                Align(
                  alignment: Alignment.centerRight,
                  child: _TemaProfil(mode: ref.watch(temaProvider), onChanged: ref.read(temaProvider.notifier).atur),
                ),
                const SizedBox(height: AppSpacing.s4),
                SizedBox(
                  height: AppSize.button,
                  child: FilledButton.tonal(
                    onPressed: () => _keluar(context, ref),
                    style: FilledButton.styleFrom(
                      backgroundColor: context.warna.surfaceRaised,
                      foregroundColor: context.warna.danger,
                      side: BorderSide(color: context.warna.line),
                    ),
                    child: const Text('Keluar'),
                  ),
                ),
                const SizedBox(height: AppSpacing.s4),
<<<<<<< HEAD
                Text('CiputraCare Doctor $_versi', style: context.teks.small, textAlign: TextAlign.center),
=======
                Text(
                  'CiputraCare Doctor $_versi · data dari MEDINFRAS (hanya baca)',
                  style: context.teks.small,
                  textAlign: TextAlign.center,
                ),
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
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

class _HeaderProfil extends StatelessWidget {
  const _HeaderProfil({required this.belumDibaca});

  final int belumDibaca;

  @override
  Widget build(BuildContext context) {
    final warna = context.warna;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/logo_ikon_transparan.png',
                    width: AppSize.logo,
                    height: AppSize.logo,
                    fit: BoxFit.contain,
                    color: Theme.of(context).brightness == Brightness.dark ? warna.brand : null,
                    semanticLabel: 'CiputraCare Doctor',
                  ),
                  const Spacer(),
                  Badge(
                    isLabelVisible: belumDibaca > 0,
                    label: Text(belumDibaca > 99 ? '99+' : '$belumDibaca'),
                    child: IconButton.filledTonal(
                      tooltip: 'Notifikasi',
                      onPressed: () => context.push(Routes.notifikasi),
                      iconSize: 20,
                      constraints: const BoxConstraints.tightFor(
                        width: AppSpacing.minTouch,
                        height: AppSpacing.minTouch,
                      ),
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s3),
              Semantics(
                header: true,
                child: Text('Profil', style: context.teks.title, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ),
      ),
    );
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s5),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [context.warna.brandSoft, context.warna.surfaceRaised]),
        borderRadius: const BorderRadius.all(AppRadius.lg),
        border: Border.all(color: context.warna.brandPastel),
        boxShadow: AppShadow.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.s2),
            decoration: BoxDecoration(shape: BoxShape.circle, color: context.warna.surfaceRaised),
            child: CircleAvatar(
              radius: 44,
              backgroundColor: context.warna.chromeStrong,
              child: Text(inisial, style: context.teks.display.copyWith(fontSize: 32, color: context.warna.onChrome)),
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
          Text(dokter.nama, style: context.teks.titleLg, textAlign: TextAlign.center),
          Text.rich(
            TextSpan(
              style: context.teks.caption.copyWith(fontSize: 11, height: 1.3, color: context.warna.inkMuted),
              children: [
<<<<<<< HEAD
                TextSpan(text: 'Dokter ${dokter.unit} · kode '),
                TextSpan(
                  text: dokter.kode,
                  style: context.teks.data.copyWith(fontSize: 11, color: context.warna.inkMuted),
                ),
=======
                Text(dokter.nama, style: context.teks.title),
                Text.rich(
                  TextSpan(
                    style: context.teks.caption,
                    children: [
                      TextSpan(text: 'Dokter ${dokter.unit} · kode '),
                      TextSpan(
                        text: dokter.kode,
                        style: context.teks.data.copyWith(color: context.warna.inkMuted),
                      ),
                    ],
                  ),
                ),
                if (shift != null && shift.isNotEmpty)
                  Text(
                    '${dokter.unit} · shift ${shift[0].toLowerCase()}${shift.substring(1)}',
                    style: context.teks.caption.copyWith(color: context.warna.ink, fontWeight: FontWeight.w600),
                  ),
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
              ],
            ),
            textAlign: TextAlign.center,
          ),
          if (shift != null && shift.isNotEmpty)
            Text(
              'Shift ${shift[0].toLowerCase()}${shift.substring(1)}',
              style: context.teks.caption.copyWith(
                fontSize: 11,
                height: 1.3,
                color: context.warna.inkMuted,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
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
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2, vertical: AppSpacing.s1),
      decoration: BoxDecoration(color: warna.surfaceRaised, borderRadius: const BorderRadius.all(AppRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.palette_outlined, size: AppSize.iconSm, color: warna.inkMuted),
          const SizedBox(width: AppSpacing.s1),
          Text('', style: context.teks.small.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(width: AppSpacing.s1),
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
        constraints: const BoxConstraints.tightFor(width: AppSpacing.minTouch - 8, height: AppSpacing.minTouch - 8),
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
        leading: _IkonProfil(ikon: ikon, aksen: aksen, latar: latar),
        title: judul,
        subtitle: keterangan,
        trailing: Switch(value: nilai, onChanged: onChanged),
      ),
    );
  }
}

class _IkonProfil extends StatelessWidget {
  const _IkonProfil({required this.ikon, required this.aksen, required this.latar});

  final IconData ikon;
  final Color aksen;
  final Color latar;

  @override
  Widget build(BuildContext context) => Container(
    width: 32,
    height: 32,
    decoration: BoxDecoration(color: latar, borderRadius: const BorderRadius.all(AppRadius.md)),
    child: Icon(ikon, color: aksen, size: AppSize.iconSm),
  );
}
