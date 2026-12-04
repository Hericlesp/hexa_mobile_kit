import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/input_field.dart';
import 'package:hexa_mobile_kit/core/widgets/primary_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                'Bem-vindo de volta',
                style: AppTypography.heading1(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.s),
              Text(
                'Faça login para acessar sua conta',
                style: AppTypography.bodyLarge(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppSpacing.xxl),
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
              const SizedBox(height: AppSpacing.s),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/recuperar-senha'),
                  child: Text(
                    'Esqueceu a senha?',
                    style: AppTypography.label(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.l),
              PrimaryButton(
                text: 'Entrar',
                onPressed: () => Navigator.pushNamed(context, '/home'),
              ),
              const SizedBox(height: AppSpacing.l),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Não tem uma conta?',
                    style: AppTypography.bodyMedium(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/cadastro'),
                    child: Text(
                      'Cadastre-se',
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