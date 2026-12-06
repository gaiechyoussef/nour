import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../pages/login_page.dart';

class NourApp extends StatelessWidget {
  const NourApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NOUR — Work Safety',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: teal),
        scaffoldBackgroundColor: background,
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: forest,
          displayColor: forest,
        ),
      ),
      home: const LoginPage(),
    );
  }
}
