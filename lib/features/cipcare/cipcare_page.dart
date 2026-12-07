import 'package:flutter/material.dart';

import '../../app/tab_page_header.dart';
import '../../core/theme/app_text.dart';

class CipCarePage extends StatelessWidget {
  const CipCarePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        const TabPageHeader(title: 'CipCare', label: 'CiputraCare Doctor'),
        Expanded(
          child: Center(child: Text('Fitur CipCare akan segera hadir', style: context.teks.body)),
        ),
      ],
    ),
  );
}
