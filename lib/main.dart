import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app/kunci_sesi.dart';
import 'app/router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/auth_controller.dart';
import 'features/auth/splash_page.dart';
import 'features/notif/pemantau_notifikasi.dart';
import 'features/profile/preferensi.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Intl.defaultLocale = 'id_ID';
  await initializeDateFormatting('id_ID');

  // Baca sesi tersimpan sebelum layar pertama: perangkat diingat â†’ PIN, selain itu â†’ masuk.
  final container = ProviderContainer();
  // Logo splash dimuat bersamaan agar bingkai pertama Flutter langsung berisi logo (tanpa kedip kosong).
  await Future.wait([container.read(authControllerProvider.notifier).muat(), SplashPage.siapkan()]);

  runApp(UncontrolledProviderScope(container: container, child: const CiputraCareApp()));
}

class CiputraCareApp extends ConsumerWidget {
  const CiputraCareApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(pemantauNotifikasiProvider);
    return MaterialApp.router(
      title: 'CiputraCare Doctor',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      darkTheme: buildAppTheme(gelap: true),
      themeMode: ref.watch(temaProvider),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          image: const DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
            opacity: 0.8,
          ),
        ),
        child: KunciSesi(child: child ?? const SizedBox()),
      ),
    );
  }
}
