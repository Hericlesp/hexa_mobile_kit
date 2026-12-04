import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class ConfiguracoesScreen extends StatefulWidget {
  const ConfiguracoesScreen({super.key});

  @override
  State<ConfiguracoesScreen> createState() => _ConfiguracoesScreenState();
}

class _ConfiguracoesScreenState extends State<ConfiguracoesScreen> {
  bool _notificacoes = true;
  bool _modoEscuro = false;
  bool _biometria = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Configurações'),
      body: ListView(
        children: [
          _buildSectionTitle('Gerais'),
          _buildTile(
            icon: Icons.language,
            title: 'Idioma',
            subtitle: 'Português (Brasil)',
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {},
          ),
          _buildTile(
            icon: Icons.currency_exchange,
            title: 'Moeda',
            subtitle: 'Real Brasileiro (BRL)',
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {},
          ),
          const Divider(),
          _buildSectionTitle('Preferências'),
          SwitchListTile(
            title: const Text('Modo escuro'),
            subtitle: const Text('Alterar aparência do aplicativo'),
            value: _modoEscuro,
            onChanged: (val) => setState(() => _modoEscuro = val),
            secondary: Icon(Icons.dark_mode, color: AppColors.textSecondary),
          ),
          SwitchListTile(
            title: const Text('Notificações push'),
            subtitle: const Text('Receber avisos em tempo real'),
            value: _notificacoes,
            onChanged: (val) => setState(() => _notificacoes = val),
            secondary: Icon(Icons.notifications, color: AppColors.textSecondary),
          ),
          SwitchListTile(
            title: const Text('Autenticação biométrica'),
            subtitle: const Text('Usar impressão digital ou rosto'),
            value: _biometria,
            onChanged: (val) => setState(() => _biometria = val),
            secondary: Icon(Icons.fingerprint, color: AppColors.textSecondary),
          ),
          const Divider(),
          _buildSectionTitle('Sobre'),
          _buildTile(
            icon: Icons.info_outline,
            title: 'Versão do aplicativo',
            subtitle: '1.0.0',
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {},
          ),
          _buildTile(
            icon: Icons.help_outline,
            title: 'Ajuda e suporte',
            subtitle: 'Central de atendimento',
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {},
          ),
          _buildTile(
            icon: Icons.policy_outlined,
            title: 'Termos de uso',
            subtitle: 'Leia nossos termos',
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {},
          ),
          _buildTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Política de privacidade',
            subtitle: 'Saiba como usamos seus dados',
            trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            onTap: () {},
          ),
          SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: AppSpacing.only(left: 16, top: 16, right: 16, bottom: 8),
      child: Text(
        title,
        style: AppTypography.caption(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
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
      trailing: trailing,
      onTap: onTap,
    );
  }
}