import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';
import 'package:hexa_mobile_kit/core/widgets/input_field.dart';
import 'package:hexa_mobile_kit/core/widgets/primary_button.dart';

class EditarRegistroScreen extends StatefulWidget {
  const EditarRegistroScreen({super.key});

  @override
  State<EditarRegistroScreen> createState() => _EditarRegistroScreenState();
}

class _EditarRegistroScreenState extends State<EditarRegistroScreen> {
  final _nomeController = TextEditingController(text: 'Nome Exemplo');
  final _emailController = TextEditingController(text: 'usuario@exemplo.com');
  final _valorController = TextEditingController(text: '1.500,00');
  String _categoriaSelecionada = 'Categoria A';
  final List<String> _categorias = ['Categoria A', 'Categoria B', 'Categoria C'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Editar Registro'),
      body: SingleChildScrollView(
        padding: AppSpacing.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Atualize os dados abaixo',
              style: AppTypography.bodyLarge(color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.xl),
            InputField(
              controller: _nomeController,
              label: 'Nome',
              hint: 'Digite o nome',
              prefixIcon: Icons.person,
            ),
            const SizedBox(height: AppSpacing.m),
            InputField(
              controller: _emailController,
              label: 'E-mail',
              hint: 'seu@email.com',
              prefixIcon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: AppSpacing.m),
            InputField(
              controller: _valorController,
              label: 'Valor',
              hint: '0,00',
              prefixIcon: Icons.attach_money,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.m),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'Categoria',
                filled: true,
                fillColor: AppColors.surfaceSecondary,
                contentPadding: AppSpacing.symmetric(vertical: AppSpacing.m, horizontal: AppSpacing.l),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.l),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
              ),
              items: _categorias.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat),
                );
              }).toList(),
              onChanged: (val) => setState(() => _categoriaSelecionada = val ?? ''),
              value: _categoriaSelecionada,
            ),
            const SizedBox(height: AppSpacing.m),
            InputField(
              label: 'Data',
              hint: '15/12/2024',
              prefixIcon: Icons.calendar_today,
              readOnly: true,
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.xl),
            PrimaryButton(
              text: 'Atualizar',
              onPressed: () {},
            ),
            const SizedBox(height: AppSpacing.l),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.l),
                ),
              ),
              child: const Text('Cancelar'),
            ),
          ],
        ),
      ),
    );
  }
}