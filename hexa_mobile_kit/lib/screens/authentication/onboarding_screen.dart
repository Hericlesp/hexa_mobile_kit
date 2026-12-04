import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.l),
            Expanded(
              child: PageView(
                children: [
                  _buildPage(
                    title: 'Bem-vindo ao HEXA+',
                    subtitle:
                        'Uma biblioteca de telas mobile para acelerar o desenvolvimento de novos aplicativos.',
                    icon: Icons.mobile_friendly,
                  ),
                  _buildPage(
                    title: 'Design System Padronizado',
                    subtitle:
                        'Cores, tipografia e componentes reutilizáveis para manter a consistência visual.',
                    icon: Icons.palette,
                  ),
                  _buildPage(
                    title: 'Pronto para usar',
                    subtitle:
                        'Selecione as telas que precisa e comece a construir seu app imediatamente.',
                    icon: Icons.rocket_launch,
                  ),
                ],
              ),
            ),
            Padding(
              padding: AppSpacing.all(AppSpacing.m),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Container(
                    margin: AppSpacing.symmetric(horizontal: AppSpacing.xs),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: AppSpacing.all(AppSpacing.m),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.l),
                    ),
                  ),
                  child: const Text(
                    'Começar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 80, color: AppColors.primary),
        const SizedBox(height: AppSpacing.xl),
        Text(
          title,
          style: AppTypography.heading1(
            color: AppColors.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.m),
        Padding(
          padding: AppSpacing.symmetric(horizontal: AppSpacing.xl),
          child: Text(
            subtitle,
            style: AppTypography.bodyLarge(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}