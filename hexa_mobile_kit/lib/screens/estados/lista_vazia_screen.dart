import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';
import 'package:hexa_mobile_kit/core/widgets/empty_state.dart';
import 'package:hexa_mobile_kit/core/widgets/primary_button.dart';

class ListaVaziaScreen extends StatelessWidget {
  const ListaVaziaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Lista Vazia'),
      body: EmptyState(
        icon: Icons.inbox_outlined,
        title: 'Nenhum registro encontrado',
        subtitle: 'Comece adicionando um novo item à lista',
        action: PrimaryButton(
          text: 'Adicionar Item',
          onPressed: () {},
        ),
      ),
    );
  }
}