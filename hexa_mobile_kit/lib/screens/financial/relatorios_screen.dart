import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class RelatoriosScreen extends StatelessWidget {
  const RelatoriosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Relatórios'),
      body: SingleChildScrollView(
        padding: AppSpacing.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Escolha o tipo de relatório',
              style: AppTypography.bodyLarge(color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.xl),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.m,
              mainAxisSpacing: AppSpacing.m,
              childAspectRatio: 1.3,
              children: [
                _buildReportCard(
                  context: context,
                  title: 'Relatório Geral',
                  subtitle: 'Resumo completo do período',
                  icon: Icons.description,
                  color: AppColors.primary,
                ),
                _buildReportCard(
                  context: context,
                  title: 'Receitas',
                  subtitle: 'Entradas financeiras',
                  icon: Icons.trending_up,
                  color: AppColors.success,
                ),
                _buildReportCard(
                  context: context,
                  title: 'Despesas',
                  subtitle: 'Saídas financeiras',
                  icon: Icons.trending_down,
                  color: AppColors.error,
                ),
                _buildReportCard(
                  context: context,
                  title: 'Fluxo de Caixa',
                  subtitle: 'Entradas e saídas por período',
                  icon: Icons.account_balance_wallet,
                  color: AppColors.info,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),

            // Filtro de período
            Text(
              'Período',
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Row(
              children: [
                Expanded(
                  child: _buildPeriodField(
                    label: 'Início',
                    value: '01/12/2024',
                  ),
                ),
                const SizedBox(width: AppSpacing.m),
                Expanded(
                  child: _buildPeriodField(
                    label: 'Fim',
                    value: '15/12/2024',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: PrimaryButton(
                text: 'Gerar Relatório',
                onPressed: () {},
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildReportCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(AppSpacing.xl),
        child: Padding(
          padding: AppSpacing.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32, color: color),
              const Spacer(),
              Text(
                title,
                style: AppTypography.heading3(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.s),
              Text(
                subtitle,
                style: AppTypography.bodySmall(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPeriodField({
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.label(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        Container(
          width: double.infinity,
          padding: AppSpacing.symmetric(vertical: AppSpacing.m, horizontal: AppSpacing.l),
          decoration: BoxDecoration(
            color: AppColors.surfaceSecondary,
            borderRadius: BorderRadius.circular(AppSpacing.l),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: AppTypography.bodyLarge(color: AppColors.textPrimary),
              ),
              const Icon(Icons.calendar_today, color: AppColors.textSecondary),
            ],
          ),
        ),
      ],
    );
  }
}