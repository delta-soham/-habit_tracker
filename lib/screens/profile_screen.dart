import 'package:flutter/material.dart';
import '../theme/pixel_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PixelTheme.background,
      body: Center(
        child: Text(
          'Profile Screen Placeholder',
          style: TextStyle(color: PixelTheme.primaryNeon, fontSize: 18),
        ),
      ),
    );
  }
}
