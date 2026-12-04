import 'package:flutter/material.dart';
import 'package:hexa_mobile_kit/core/theme/app_colors.dart';
import 'package:hexa_mobile_kit/core/theme/app_spacing.dart';
import 'package:hexa_mobile_kit/core/theme/app_typography.dart';

class NotificacoesScreen extends StatefulWidget {
  const NotificacoesScreen({super.key});

  @override
  State<NotificacoesScreen> createState() => _NotificacoesScreenState();
}

class _NotificacoesScreenState extends State<NotificacoesScreen> {
  final List<Map<String, String>> _notificacoes = List.generate(10, (index) {
    return {
      'titulo': 'Notificação ${index + 1}',
      'descricao': 'Esta é uma notificação de exemplo ${index + 1}',
      'hora': '${10 + index}:30',
      'lida': index.isEven,
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Notificações'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.mark_all_read),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _notificacoes.length,
        itemBuilder: (context, index) {
          final notif = _notificacoes[index];
          return Card(
            margin: AppSpacing.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.s),
            elevation: 0,
            color: notif['lida'] == 'true' ? AppColors.surface : AppColors.primaryLight,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: notif['lida'] == 'true' ? AppColors.border : AppColors.primary,
              ),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: notif['lida'] == 'true'
                    ? AppColors.textSecondary.withOpacity(0.1)
                    : AppColors.primary,
                child: Icon(
                  Icons.notifications,
                  color: notif['lida'] == 'true'
                      ? AppColors.textSecondary
                      : Colors.white,
                ),
              ),
              title: Text(
                notif['titulo']!,
                style: TextStyle(
                  fontWeight: notif['lida'] == 'true'
                      ? FontWeight.normal
                      : FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    notif['descricao']!,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notif['hora']!,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              trailing: notif['lida'] == 'true'
                  ? null
                  : Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}