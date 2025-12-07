import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:finalproyect/providers/app_providers.dart';
import 'package:finalproyect/data/models/transaction_model.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AddTransactionScreen extends ConsumerStatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  ConsumerState<AddTransactionScreen> createState() =>
      _AddTransactionScreenState();
}

class _AddTransactionScreenState extends ConsumerState<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String _type = 'expense';
  String? _categoryId;
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveTransaction() async {
    if (_formKey.currentState!.validate()) {
      if (_categoryId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Por favor selecciona una categoría')),
        );
        return;
      }

      final transaction = Transaction(
        title: _titleController.text,
        amount: double.parse(_amountController.text),
        type: _type,
        categoryId: _categoryId!,
        date: _selectedDate,
        note: _noteController.text,
      );

      // Check budget
      if (_type == 'expense') {
        final budget = ref.read(budgetNotifierProvider);
        if (budget > 0) {
          final transactions = ref.read(transactionsProvider);
          final currentMonthExpenses = transactions
              .where(
                (t) =>
                    t.type == 'expense' &&
                    t.date.month == _selectedDate.month &&
                    t.date.year == _selectedDate.year,
              )
              .fold(0.0, (sum, t) => sum + t.amount);

          if (currentMonthExpenses + transaction.amount > budget) {
            final proceed = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('¡Alerta de Presupuesto!'),
                content: Text(
                  'Esta transacción excederá tu presupuesto mensual de \$${budget.toStringAsFixed(2)}.\n'
                  'Gasto actual: \$${currentMonthExpenses.toStringAsFixed(2)}\n'
                  'Nuevo total: \$${(currentMonthExpenses + transaction.amount).toStringAsFixed(2)}',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancelar'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Continuar'),
                  ),
                ],
              ),
            );

            if (proceed != true) return;
          }
        }
      }

      await ref.read(transactionsProvider.notifier).addTransaction(transaction);

      if (mounted) {
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final filteredCategories = categories
        .where((c) => c.type == _type)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Transacción')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Type Selector
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'expense',
                    label: Text('Gasto'),
                    icon: Icon(LucideIcons.arrowUp),
                  ),
                  ButtonSegment(
                    value: 'income',
                    label: Text('Ingreso'),
                    icon: Icon(LucideIcons.arrowDown),
                  ),
                ],
                selected: {_type},
                onSelectionChanged: (Set<String> newSelection) {
                  setState(() {
                    _type = newSelection.first;
                    _categoryId = null; // Reset category when type changes
                  });
                },
              ),
              const SizedBox(height: 24),

              // Title Input
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  prefixIcon: Icon(LucideIcons.type),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un título';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Amount Input
              TextFormField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Monto',
                  prefixIcon: Icon(LucideIcons.dollarSign),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un monto';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Ingresa un número válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Category Selector
              DropdownButtonFormField<String>(
                value: _categoryId,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: Icon(LucideIcons.tag),
                  border: OutlineInputBorder(),
                ),
                items: filteredCategories.map((category) {
                  return DropdownMenuItem(
                    value: category.id,
                    child: Row(
                      children: [
                        // Icon(IconData(category.iconCode, fontFamily: 'LucideIcons')), // Placeholder for dynamic icon
                        const SizedBox(width: 8),
                        Text(category.name),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _categoryId = value;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Date Picker
              ListTile(
                title: const Text('Fecha'),
                subtitle: Text(_selectedDate.toString().split(' ')[0]),
                leading: const Icon(LucideIcons.calendar),
                shape: RoundedRectangleBorder(
                  side: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedDate = picked;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),

              // Note Input
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(
                  labelText: 'Nota (Opcional)',
                  prefixIcon: Icon(LucideIcons.stickyNote),
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 32),

              // Save Button
              FilledButton.icon(
                onPressed: _saveTransaction,
                icon: const Icon(LucideIcons.save),
                label: const Text('Guardar'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
