import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';
import 'package:hexa_mobile_kit/core/widgets/bottom_navigation.dart';
import 'package:hexa_mobile_kit/core/widgets/card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<String> _categories = [
    'Todos',
    'Em alta',
    'Recomendados',
    'Categorias',
  ];

  final List<String> _pageTitles = [
    'Início',
    'Busca',
    'Notificações',
    'Perfil',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarWidget(title: _pageTitles[_selectedIndex]),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomePage(),
          _buildSearchPage(),
          _buildNotificationsPage(),
          _buildProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget _buildHomePage() {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: AppSpacing.all(AppSpacing.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Olá, Usuário',
                      style: AppTypography.heading2(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppSpacing.l),
                      ),
                      child: const Icon(Icons.person, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.m),
                Container(
                  padding: AppSpacing.symmetric(
                    vertical: AppSpacing.s,
                    horizontal: AppSpacing.m,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.xl),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: AppColors.textSecondary),
                      const SizedBox(width: AppSpacing.m),
                      Expanded(
                        child: Text(
                          'Buscar...',
                          style: AppTypography.bodyLarge(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: AppSpacing.symmetric(horizontal: AppSpacing.m),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Em destaque',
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
                  ),
                  const SizedBox(height: AppSpacing.m),
                  SizedBox(
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: AppSpacing.symmetric(horizontal: AppSpacing.m),
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return CardWidget(
                          child: Container(
                            width: 160,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(AppSpacing.xl),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryLight,
                                    borderRadius: BorderRadius.circular(AppSpacing.l),
                                  ),
                                  child: const Center(
                                    child: Icon(Icons.image, color: AppColors.primary),
                                  ),
                                ),
                                Padding(
                                  padding: AppSpacing.all(AppSpacing.m),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Item ${index + 1}',
                                        style: AppTypography.bodyLarge(
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: AppSpacing.s),
                                      Text(
                                        'Descrição do item',
                                        style: AppTypography.bodySmall(
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Padding(
                    padding: AppSpacing.symmetric(horizontal: AppSpacing.m),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Categorias',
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
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Padding(
                    padding: AppSpacing.symmetric(horizontal: AppSpacing.m),
                    child: Wrap(
                      spacing: AppSpacing.m,
                      runSpacing: AppSpacing.m,
                      children: List.generate(8, (index) {
                        return FilterChip(
                          label: Text(_categories[index % _categories.length]),
                          selected: false,
                          onSelected: (val) {},
                          backgroundColor: AppColors.surfaceSecondary,
                          selectedColor: AppColors.primary,
                          labelStyle: AppTypography.label(
                            color: AppColors.textSecondary,
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchPage() {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search, size: 80, color: AppColors.textSecondary),
            const SizedBox(height: AppSpacing.l),
            Text(
              'Busca',
              style: AppTypography.heading2(color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              'Funcionalidade de busca em desenvolvimento',
              style: AppTypography.bodyMedium(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationsPage() {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.notifications_none, size: 80, color: AppColors.textSecondary),
            const SizedBox(height: AppSpacing.l),
            Text(
              'Notificações',
              style: AppTypography.heading2(color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              'Central de notificações em desenvolvimento',
              style: AppTypography.bodyMedium(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilePage() {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 80, color: AppColors.textSecondary),
            const SizedBox(height: AppSpacing.l),
            Text(
              'Perfil',
              style: AppTypography.heading2(color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              'Página de perfil em desenvolvimento',
              style: AppTypography.bodyMedium(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}