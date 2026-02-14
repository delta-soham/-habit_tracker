import 'package:flutter/material.dart';
import 'main_scaffold.dart';
import 'theme/pixel_theme.dart';

void main() {
  runApp(const PixelTaskApp());
}

class PixelTaskApp extends StatelessWidget {
  const PixelTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pixel Task',
      theme: PixelTheme.darkTheme,
      home: MainScaffold(),
      debugShowCheckedModeBanner: false,
    );
  }
}
