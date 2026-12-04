import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Perfil', showBack: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.all(AppSpacing.m),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.l),
              Center(
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                          ),
                          child: const Icon(Icons.person, size: 50, color: Colors.white),
                        ),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(Icons.check, size: 16, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.m),
                    Text(
                      'Usuário Exemplo',
                      style: AppTypography.heading3(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s),
                    Text(
                      'usuario@exemplo.com',
                      style: AppTypography.bodyMedium(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _buildMenuItem(
                icon: Icons.person_outline,
                title: 'Meus dados',
                subtitle: 'Editar informações pessoais',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.email_outlined,
                title: 'E-mail',
                subtitle: 'Alterar endereço de e-mail',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.phone_outlined,
                title: 'Telefone',
                subtitle: 'Atualizar número de contato',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.location_on_outlined,
                title: 'Endereço',
                subtitle: 'Gerenciar endereços cadastrados',
                onTap: () {},
              ),
              const Divider(),
              _buildMenuItem(
                icon: Icons.security_outlined,
                title: 'Segurança',
                subtitle: 'Alterar senha e autenticação',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.notifications_outlined,
                title: 'Notificações',
                subtitle: 'Gerenciar preferências de avisos',
                onTap: () {},
              ),
              const SizedBox(height: AppSpacing.l),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.l),
                    ),
                  ),
                  child: const Text(
                    'Sair da conta',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.surfaceSecondary,
        child: Icon(icon, color: AppColors.textSecondary, size: 20),
      ),
      title: Text(
        title,
        style: AppTypography.bodyLarge(color: AppColors.textPrimary),
      ),
      subtitle: Text(
        subtitle,
        style: AppTypography.bodySmall(color: AppColors.textSecondary),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}