import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';
import 'package:hexa_mobile_kit/core/widgets/error_state.dart';
import 'package:hexa_mobile_kit/core/widgets/primary_button.dart';

class ErroGenericoScreen extends StatelessWidget {
  const ErroGenericoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Erro'),
      body: ErrorState(
        title: 'Ocorreu um erro inesperado',
        subtitle: 'Tente novamente ou entre em contato com o suporte',
        action: Column(
          children: [
            PrimaryButton(
              text: 'Tentar Novamente',
              onPressed: () {},
            ),
            const SizedBox(height: AppSpacing.m),
            TextButton(
              onPressed: () {},
              child: Text(
                'Voltar para a tela inicial',
                style: AppTypography.label(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}