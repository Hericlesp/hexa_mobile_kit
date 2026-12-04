import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';

class ErrorState extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? action;

  const ErrorState({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacing.all(AppSpacing.l),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 80,
              color: AppColors.error,
            ),
            const SizedBox(height: AppSpacing.l),
            Text(
              title,
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.s),
              Text(
                subtitle!,
                style: AppTypography.bodyMedium(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: AppSpacing.xl),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}