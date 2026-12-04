import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class ScreenPreview extends StatelessWidget {
  final String id;
  final String title;
  final String category;
  final String status;
  final Widget screen;

  const ScreenPreview({
    super.key,
    required this.id,
    required this.title,
    required this.category,
    required this.status,
    required this.screen,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: title,
        showBack: true,
        actions: [
          Chip(
            label: Text(
              status,
              style: const TextStyle(fontSize: 12, color: Colors.white),
            ),
            backgroundColor: _getStatusColor(status),
          ),
        ],
      ),
      body: screen,
      bottomNavigationBar: Container(
        padding: AppSpacing.all(AppSpacing.m),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.tag, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text(
                  'ID: $id',
                  style: AppTypography.bodySmall(color: AppColors.textSecondary),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.category, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text(
                  category,
                  style: AppTypography.bodySmall(color: AppColors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.info, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Text(
                  'Status: $status',
                  style: AppTypography.bodySmall(color: AppColors.textSecondary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'concluída':
      case 'concluida':
        return AppColors.success;
      case 'em desenvolvimento':
        return AppColors.info;
      case 'revisão necessária':
      case 'revisao necessaria':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }
}