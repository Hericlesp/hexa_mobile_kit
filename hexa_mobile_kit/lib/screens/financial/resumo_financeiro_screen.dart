import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class ResumoFinanceiroScreen extends StatelessWidget {
  const ResumoFinanceiroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Resumo Financeiro'),
      body: SingleChildScrollView(
        padding: AppSpacing.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Saldo principal
            Container(
              width: double.infinity,
              padding: AppSpacing.all(AppSpacing.xl),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
                borderRadius: BorderRadius.circular(AppSpacing.xxl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Saldo Total',
                    style: AppTypography.bodyLarge(color: Colors.white70),
                  ),
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    'R\$ 8.300,00',
                    style: AppTypography.display(
                      color: Colors.white,
                      fontSize: 36,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Row(
                    children: [
                      _buildMiniStat('Receitas', 'R\$ 12.500,00', AppColors.success),
                      const SizedBox(width: AppSpacing.l),
                      _buildMiniStat('Despesas', 'R\$ 4.200,00', AppColors.error),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Resumo por categoria
            Text(
              'Resumo por Categoria',
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            _buildCategoriaRow('Alimentação', '-R\$ 850,00', AppColors.error, 35),
            _buildCategoriaRow('Transporte', '-R\$ 320,00', AppColors.warning, 25),
            _buildCategoriaRow('Lazer', '-R\$ 180,00', AppColors.info, 15),
            _buildCategoriaRow('Salário', '+R\$ 5.000,00', AppColors.success, 60),
            const SizedBox(height: AppSpacing.xl),

            // Últimas movimentações
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Últimas Movimentações',
                  style: AppTypography.heading3(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Ver todos',
                  style: AppTypography.label(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                final isEntrada = index.isEven;
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isEntrada
                        ? AppColors.success.withOpacity(0.1)
                        : AppColors.error.withOpacity(0.1),
                    child: Icon(
                      isEntrada ? Icons.arrow_downward : Icons.arrow_upward,
                      color: isEntrada ? AppColors.success : AppColors.error,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    isEntrada ? 'Recebimento' : 'Pagamento',
                    style: AppTypography.bodyLarge(color: AppColors.textPrimary),
                  ),
                  subtitle: Text(
                    '15/12/2024 • ${14 - index}h${index % 2 == 0 ? '30' : '00'}',
                    style: AppTypography.bodySmall(color: AppColors.textSecondary),
                  ),
                  trailing: Text(
                    '${isEntrada ? '+' : '-'}R\$ ${(index + 1) * 150},00',
                    style: AppTypography.label(
                      color: isEntrada ? AppColors.success : AppColors.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.bodySmall(color: Colors.white70),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTypography.bodyLarge(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriaRow(String nome, String valor, Color cor, double porcentagem) {
    return Padding(
      padding: AppSpacing.only(bottom: AppSpacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                nome,
                style: AppTypography.bodyMedium(color: AppColors.textPrimary),
              ),
              Text(
                valor,
                style: AppTypography.bodyMedium(
                  color: cor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.m),
            child: LinearProgressIndicator(
              value: porcentagem / 100,
              backgroundColor: AppColors.border,
              color: cor,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$porcentagem%',
            style: AppTypography.bodySmall(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}