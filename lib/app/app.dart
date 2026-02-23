import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/home/home_page.dart';

class KrutiDevApp extends StatelessWidget {
  const KrutiDevApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KrutiDev 010 Converter',
      theme: AppTheme.light,
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
