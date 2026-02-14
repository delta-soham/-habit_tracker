import 'package:flutter/material.dart';
import '../theme/pixel_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PixelTheme.background,
      body: Center(
        child: Text(
          'Progress Screen Placeholder',
          style: TextStyle(color: PixelTheme.primaryNeon, fontSize: 18),
        ),
      ),
    );
  }
}
