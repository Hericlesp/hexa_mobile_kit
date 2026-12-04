import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class DetalhesScreen extends StatelessWidget {
  const DetalhesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarWidget(
        title: 'Detalhes',
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppSpacing.xl),
                ),
                child: const Icon(Icons.image, size: 48, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            Center(
              child: Text(
                'Item Exemplo',
                style: AppTypography.heading1(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s),
            Center(
              child: Text(
                'Descrição completa do item selecionado',
                style: AppTypography.bodyLarge(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Informações
            Text(
              'Informações',
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            _buildInfoRow('ID', '#123456'),
            _buildInfoRow('Categoria', 'Categoria A'),
            _buildInfoRow('Status', 'Ativo', status: true),
            _buildInfoRow('Data de criação', '15/12/2024'),
            _buildInfoRow('Última atualização', '15/12/2024 14:30'),
            const SizedBox(height: AppSpacing.xl),

            // Observações
            Text(
              'Observações',
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Container(
              width: double.infinity,
              padding: AppSpacing.all(AppSpacing.l),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.xl),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(
                'Esta é uma observação de exemplo sobre o item selecionado. '
                'Use este campo para adicionar informações adicionais e contexto relevante.',
                style: AppTypography.bodyLarge(color: AppColors.textSecondary),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),

            // Ações
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.l),
                      ),
                    ),
                    child: const Text(
                      'Editar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.m),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.l),
                      ),
                    ),
                    child: const Text(
                      'Excluir',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool status = false}) {
    return Padding(
      padding: AppSpacing.only(bottom: AppSpacing.m),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTypography.bodyMedium(color: AppColors.textSecondary),
          ),
          status
              ? Container(
                  padding: AppSpacing.symmetric(horizontal: AppSpacing.s, vertical: AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSpacing.m),
                  ),
                  child: Text(
                    value,
                    style: AppTypography.bodySmall(
                      color: AppColors.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : Text(
                  value,
                  style: AppTypography.bodyMedium(color: AppColors.textPrimary),
                ),
        ],
      ),
    );
  }
}