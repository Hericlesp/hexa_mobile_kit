import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';
import 'package:hexa_mobile_kit/core/widgets/card_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Dashboard'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.l),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(Icons.notifications_none, color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.m),
              Text(
                'Visão geral dos seus indicadores',
              const SizedBox(height: AppSpacing.m),
              Text(
                'Visão geral dos seus indicadores',
                style: AppTypography.bodyLarge(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Cards de resumo
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Receitas',
                      value: 'R\$ 12.500,00',
                      icon: Icons.trending_up,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.m),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Despesas',
                      value: 'R\$ 4.200,00',
                      icon: Icons.trending_down,
                      color: AppColors.error,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.m),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Saldo',
                      value: 'R\$ 8.300,00',
                      icon: Icons.account_balance_wallet,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.m),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Transações',
                      value: '124',
                      icon: Icons.receipt_long,
                      color: AppColors.info,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),

              // Gráfico placeholder
              CardWidget(
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.xl),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.insert_chart, size: 48, color: AppColors.textSecondary),
                        SizedBox(height: 16),
                        Text('Gráfico Financeiro', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        SizedBox(height: 8),
                        Text('Dados demonstrativos', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Atividades recentes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Atividades Recentes',
                    style: AppTypography.heading3(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'Ver todos',
                    style: AppTypography.label(color: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.m),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return CardWidget(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primaryLight,
                        child: Icon(Icons.person, color: AppColors.primary),
                      ),
                      title: Text(
                        'Transação ${index + 1}',
                        style: AppTypography.bodyLarge(color: AppColors.textPrimary),
                      ),
                      subtitle: Text(
                        '15/12/2024 • 14:30',
                        style: AppTypography.bodySmall(color: AppColors.textSecondary),
                      ),
                      trailing: Text(
                        index.isEven ? 'R\$ 450,00' : '-R\$ 120,00',
                        style: AppTypography.label(
                          color: index.isEven ? AppColors.success : AppColors.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return CardWidget(
      child: Container(
        padding: AppSpacing.all(AppSpacing.l),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.xl),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyMedium(color: AppColors.textSecondary),
                ),
                Icon(icon, color: color, size: 24),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              value,
              style: AppTypography.heading2(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}