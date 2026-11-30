import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../app/tab_page_header.dart';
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
    final belum = ref.watch(jumlahBelumDibacaProvider);
    final bioTersedia = ref.watch(biometrikTersediaProvider).valueOrNull ?? false;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const TabPageHeader(title: 'Profil'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.s4, AppSpacing.s4, AppSpacing.s4, AppSpacing.s6),
              children: [
                if (dokter != null) _KartuDokter(dokter),
                const SizedBox(height: AppSpacing.s4),
                ListCard(
                  children: [
                    ListCardItem(
                      leading: _IkonProfil(
                        ikon: Icons.notifications_none_rounded,
                        aksen: context.warna.brand,
                        latar: context.warna.brandSoft,
                      ),
                      title: 'Notifikasi',
                      subtitle: belum == 0 ? 'Semua sudah dibaca' : '$belum belum dibaca',
                      onTap: () => context.push(Routes.notifikasi),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s4),
                const SectionTitle('Tampilan'),
                const SizedBox(height: AppSpacing.s2),
                SurfaceCard(
                  padding: const EdgeInsets.all(AppSpacing.s3),
                  child: SegmentedTabs(
                    segmen: const [(label: 'Terang', count: null), (label: 'Gelap', count: null)],
                    selected: const [ThemeMode.light, ThemeMode.dark].indexOf(ref.watch(temaProvider)),
                    onChanged: (i) => ref.read(temaProvider.notifier).atur(const [ThemeMode.light, ThemeMode.dark][i]),
                  ),
                ),
                const SizedBox(height: AppSpacing.s4),
                const SectionTitle('Keamanan dan pemberitahuan'),
                const SizedBox(height: AppSpacing.s2),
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
                      judul: 'Pasien baru triage 1â€“2',
                      keterangan: 'Bunyi dan getar',
                      nilai: pref.notifPasienBaru,
                      onChanged: ref.read(preferensiProvider.notifier).aturNotifPasienBaru,
                    ),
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
                Text(
                  'CiputraCare Doctor $_versi Â· data dari MEDINFRAS (hanya baca)',
                  style: context.teks.small,
                  textAlign: TextAlign.center,
                ),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4, vertical: AppSpacing.s5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [context.warna.chromeStrong, context.warna.chrome],
        ),
        borderRadius: const BorderRadius.all(AppRadius.lg),
        border: Border.all(color: context.warna.chrome),
        boxShadow: AppShadow.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.s1),
            decoration: BoxDecoration(shape: BoxShape.circle, color: context.warna.gold),
            child: CircleAvatar(
              radius: 44,
              backgroundColor: context.warna.brandSoft,
              child: Text(inisial, style: context.teks.display.copyWith(fontSize: 32, color: context.warna.brand)),
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
          Text(
            dokter.nama,
            style: context.teks.titleLg.copyWith(color: context.warna.onChrome),
            textAlign: TextAlign.center,
          ),
          Text.rich(
            TextSpan(
              style: context.teks.caption.copyWith(color: context.warna.onBrandMuted),
              children: [
                TextSpan(text: 'Dokter ${dokter.unit} · kode '),
                TextSpan(
                  text: dokter.kode,
                  style: context.teks.data.copyWith(color: context.warna.onBrandMuted),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          if (shift != null && shift.isNotEmpty)
            Text(
              'Shift ${shift[0].toLowerCase()}${shift.substring(1)}',
              style: context.teks.caption.copyWith(color: context.warna.onBrandMuted, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
        ],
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
