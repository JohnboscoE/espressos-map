import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

import 'espressos_map.dart';
import 'splash_screen.dart'; // import your splash screen

Future<void> main() async {
  runApp(
    DevicePreview(
      enabled: false,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true, // 👈 needed for DevicePreview
      builder: DevicePreview.appBuilder,
      home: const SplashScreen(), // 👈 show splash first
    );
  }
}
