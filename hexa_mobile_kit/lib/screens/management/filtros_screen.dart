import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';
import 'package:hexa_mobile_kit/core/widgets/app_bar_widget.dart';

class FiltrosScreen extends StatefulWidget {
  const FiltrosScreen({super.key});

  @override
  State<FiltrosScreen> createState() => _FiltrosScreenState();
}

class _FiltrosScreenState extends State<FiltrosScreen> {
  String _statusSelecionado = 'Todos';
  final List<String> _statusOpcoes = ['Todos', 'Ativo', 'Inativo', 'Pendente'];
  DateTime? _dataInicial;
  DateTime? _dataFinal;
  bool _apenasFavoritos = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppBarWidget(title: 'Filtros'),
      body: SingleChildScrollView(
        padding: AppSpacing.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status
            Text(
              'Status',
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Wrap(
              spacing: AppSpacing.m,
              runSpacing: AppSpacing.m,
              children: _statusOpcoes.map((status) {
                final isSelected = _statusSelecionado == status;
                return FilterChip(
                  label: Text(status),
                  selected: isSelected,
                  onSelected: (val) => setState(() => _statusSelecionado = status),
                  backgroundColor: AppColors.surfaceSecondary,
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Período
            Text(
              'Período',
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Row(
              children: [
                Expanded(
                  child: _buildDateField(
                    label: 'Data inicial',
                    value: _dataInicial != null
                        ? '${_dataInicial!.day}/${_dataInicial!.month}/${_dataInicial!.year}'
                        : null,
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (date != null) setState(() => _dataInicial = date);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.m),
                Expanded(
                  child: _buildDateField(
                    label: 'Data final',
                    value: _dataFinal != null
                        ? '${_dataFinal!.day}/${_dataFinal!.month}/${_dataFinal!.year}'
                        : null,
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (date != null) setState(() => _dataFinal = date);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),

            // Opções
            Text(
              'Opções',
              style: AppTypography.heading3(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            SwitchListTile(
              title: const Text('Apenas favoritos'),
              subtitle: const Text('Mostrar somente itens favoritos'),
              value: _apenasFavoritos,
              onChanged: (val) => setState(() => _apenasFavoritos = val),
              secondary: const Icon(Icons.favorite_border, color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Ações
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.l),
                      ),
                    ),
                    child: const Text('Limpar filtros'),
                  ),
                ),
                const SizedBox(width: AppSpacing.m),
                Expanded(
                  child: PrimaryButton(
                    text: 'Aplicar filtros',
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required String? value,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.label(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        InkWell(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: AppSpacing.symmetric(vertical: AppSpacing.m, horizontal: AppSpacing.l),
            decoration: BoxDecoration(
              color: AppColors.surfaceSecondary,
              borderRadius: BorderRadius.circular(AppSpacing.l),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value ?? 'Selecionar',
                  style: AppTypography.bodyLarge(
                    color: value != null ? AppColors.textPrimary : AppColors.textSecondary,
                  ),
                ),
                const Icon(Icons.calendar_today, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}