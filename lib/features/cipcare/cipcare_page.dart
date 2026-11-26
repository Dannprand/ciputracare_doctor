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
        Padding(
          padding: AppSpacing.tabBody,
          child: SurfaceCard(child: EmptyState(icon: Icons.local_hospital_outlined, title: 'Fitur CipCare akan segera hadir')),
        ),
      ],
    ),
  );
}
