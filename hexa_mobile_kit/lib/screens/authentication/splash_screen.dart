import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/onboarding');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.build_circle,
              size: 100,
              color: Colors.white,
            ),
            const SizedBox(height: AppSpacing.l),
            Text(
              'HEXA+',
              style: AppTypography.display(
                color: Colors.white,
                fontSize: 48,
              ),
            ),
            const SizedBox(height: AppSpacing.s),
            Text(
              'Mobile UI Kit',
              style: AppTypography.bodyLarge(
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}