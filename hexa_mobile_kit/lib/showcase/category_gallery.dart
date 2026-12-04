import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class CategoryGallery extends StatelessWidget {
  const CategoryGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: 'Categorias de Telas'),
      body: Padding(
        padding: AppSpacing.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Escolha uma categoria',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Visualize todas as telas disponíveis por categoria.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _buildCategoryCard(
                    context: context,
                    title: 'Autenticação',
                    icon: Icons.login,
                    color: AppColors.primary,
                    count: 15,
                    route: '/auth',
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Navegação',
                    icon: Icons.dashboard,
                    color: AppColors.secondary,
                    count: 9,
                    route: '/nav',
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Cadastros',
                    icon: Icons.list_alt,
                    color: AppColors.info,
                    count: 10,
                    route: '/mgmt',
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Financeiro',
                    icon: Icons.attach_money,
                    color: AppColors.success,
                    count: 10,
                    route: '/fin',
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Comercial',
                    icon: Icons.store,
                    color: AppColors.warning,
                    count: 10,
                    route: '/com',
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Comunicação',
                    icon: Icons.chat,
                    color: AppColors.primary,
                    count: 6,
                    route: '/comm',
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Estados',
                    icon: Icons.error_outline,
                    color: AppColors.error,
                    count: 8,
                    route: '/states',
                  ),
                  _buildCategoryCard(
                    context: context,
                    title: 'Dispositivo',
                    icon: Icons.device_unknown,
                    color: AppColors.textSecondary,
                    count: 6,
                    route: '/device',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Color color,
    required int count,
    required String route,
  }) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: AppSpacing.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32, color: color),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$count telas',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}