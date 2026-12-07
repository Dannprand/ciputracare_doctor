import 'package:flutter/material.dart';

import '../../app/tab_page_header.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/widgets.dart';

class CipCarePage extends StatelessWidget {
  const CipCarePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        const TabPageHeader(title: 'CipCare'),
<<<<<<< HEAD
        Expanded(
          child: Center(
            child: Text('Fitur CipCare akan segera hadir', style: context.teks.body.copyWith(fontSize: 13.4)),
          ),
=======
        Padding(
          padding: AppSpacing.tabBody,
          child: SurfaceCard(child: EmptyState(icon: Icons.local_hospital_outlined, title: 'Fitur CipCare akan segera hadir')),
>>>>>>> 1c170cbfb6f0e9c3d82e4e0081b5068ed0f61d21
        ),
      ],
    ),
  );
}
