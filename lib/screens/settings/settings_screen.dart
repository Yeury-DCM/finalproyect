import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finalproyect/providers/app_providers.dart';
import 'package:finalproyect/core/utils/pdf_generator.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeModeNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(LucideIcons.moon),
            title: const Text('Modo Oscuro'),
            trailing: Switch(
              value: isDark,
              onChanged: (value) {
                ref.read(themeModeNotifierProvider.notifier).toggleTheme();
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(LucideIcons.fileText),
            title: const Text('Exportar PDF'),
            onTap: () async {
              final transactions = ref.read(transactionsProvider);
              await PdfGenerator.generateTransactionReport(transactions);
            },
          ),
          ListTile(
            leading: const Icon(LucideIcons.wallet),
            title: const Text('Presupuesto Mensual'),
            subtitle: Consumer(
              builder: (context, ref, child) {
                final budget = ref.watch(budgetNotifierProvider);
                return Text(budget > 0 ? '\$${budget.toStringAsFixed(2)}' : 'No definido');
              },
            ),
            onTap: () {
              _showBudgetDialog(context, ref);
            },
          ),
          ListTile(
            leading: const Icon(LucideIcons.trash2),
            title: const Text('Borrar todos los datos'),
            textColor: Colors.red,
            iconColor: Colors.red,
            onTap: () {
              // TODO: Implement delete all
            },
          ),
        ],
      ),
    );
  }

  void _showBudgetDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController(
      text: ref.read(budgetNotifierProvider).toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Definir Presupuesto'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Monto Mensual',
            prefixIcon: Icon(LucideIcons.dollarSign),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              final amount = double.tryParse(controller.text);
              if (amount != null) {
                ref.read(budgetNotifierProvider.notifier).setBudget(amount);
                Navigator.pop(context);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
