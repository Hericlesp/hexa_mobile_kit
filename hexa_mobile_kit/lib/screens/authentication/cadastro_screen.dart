import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/input_field.dart';
import 'package:hexa_mobile_kit/core/widgets/primary_button.dart';

class CadastroScreen extends StatelessWidget {
  const CadastroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.l),
              Text(
                'Criar conta',
                style: AppTypography.heading1(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.s),
              Text(
                'Preencha os dados abaixo',
                style: AppTypography.bodyLarge(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.xxl),
              InputField(
                label: 'Nome completo',
                hint: 'João Silva',
                prefixIcon: Icons.person,
              ),
              const SizedBox(height: AppSpacing.m),
              InputField(
                label: 'E-mail',
                hint: 'seu@email.com',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: AppSpacing.m),
              InputField(
                label: 'Senha',
                hint: '••••••••',
                prefixIcon: Icons.lock,
                obscureText: true,
              ),
              const SizedBox(height: AppSpacing.m),
              InputField(
                label: 'Confirmar senha',
                hint: '••••••••',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: AppSpacing.m),
              Row(
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (val) {},
                    activeColor: AppColors.primary,
                  ),
                  const SizedBox(width: AppSpacing.s),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: AppTypography.bodySmall(
                          color: AppColors.textSecondary,
                        ),
                        children: [
                          const TextSpan(text: 'Concordo com os '),
                          TextSpan(
                            text: 'Termos de Uso',
                            style: AppTypography.bodySmall(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const TextSpan(text: ' e '),
                          TextSpan(
                            text: 'Política de Privacidade',
                            style: AppTypography.bodySmall(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.l),
              PrimaryButton(
                text: 'Criar conta',
                onPressed: () => Navigator.pushNamed(context, '/login'),
              ),
              const SizedBox(height: AppSpacing.l),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Já tem uma conta?',
                    style: AppTypography.bodyMedium(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Faça login',
                      style: AppTypography.label(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}