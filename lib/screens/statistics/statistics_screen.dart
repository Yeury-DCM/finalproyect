import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:finalproyect/providers/app_providers.dart';
import 'package:finalproyect/data/models/category_model.dart';
import 'package:finalproyect/core/constants/app_constants.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(transactionsProvider);
    final categories = ref.watch(categoriesProvider);

    // Calculate totals by category for expenses
    final Map<String, double> categoryTotals = {};
    double totalExpense = 0;
    double totalIncome = 0;

    for (var transaction in transactions) {
      if (transaction.type == 'expense') {
        categoryTotals.update(
          transaction.categoryId,
          (value) => value + transaction.amount,
          ifAbsent: () => transaction.amount,
        );
        totalExpense += transaction.amount;
      } else {
        totalIncome += transaction.amount;
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Estadísticas')),
      body: transactions.isEmpty
          ? const Center(child: Text('No hay datos suficientes'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Ingresos vs Gastos',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 250,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY:
                            (totalIncome > totalExpense
                                ? totalIncome
                                : totalExpense) *
                            1.2,
                        barTouchData: BarTouchData(enabled: false),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                const style = TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                );
                                String text;
                                switch (value.toInt()) {
                                  case 0:
                                    text = 'Ingresos';
                                    break;
                                  case 1:
                                    text = 'Gastos';
                                    break;
                                  default:
                                    text = '';
                                }
                                return SideTitleWidget(
                                  axisSide: meta.axisSide,
                                  space: 4,
                                  child: Text(text, style: style),
                                );
                              },
                            ),
                          ),
                          leftTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          BarChartGroupData(
                            x: 0,
                            barRods: [
                              BarChartRodData(
                                toY: totalIncome,
                                color: Colors.green,
                                width: 30,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          ),
                          BarChartGroupData(
                            x: 1,
                            barRods: [
                              BarChartRodData(
                                toY: totalExpense,
                                color: Colors.red,
                                width: 30,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Gastos por Categoría',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 250,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 0,
                        centerSpaceRadius: 40,
                        sections: categoryTotals.entries.map((entry) {
                          final category = categories.firstWhere(
                            (c) => c.id == entry.key,
                            orElse: () => Category(
                              name: 'Unknown',
                              iconName: 'help',
                              colorValue: 0xFF9E9E9E,
                              type: 'expense',
                            ),
                          );
                          final percentage = (entry.value / totalExpense) * 100;

                          return PieChartSectionData(
                            color: Color(category.colorValue),
                            value: entry.value,
                            title: '${percentage.toStringAsFixed(1)}%',
                            radius: 50,
                            titleStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  ...categoryTotals.entries.map((entry) {
                    final category = categories.firstWhere(
                      (c) => c.id == entry.key,
                      orElse: () => Category(
                        name: 'Unknown',
                        iconName: 'help',
                        colorValue: 0xFF9E9E9E,
                        type: 'expense',
                      ),
                    );
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Color(category.colorValue),
                        radius: 8,
                      ),
                      title: Text(category.name),
                      trailing: Text(
                        '${AppConstants.currencySymbol}${entry.value.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    );
                  }),
                ],
              ),
            ),
    );
  }
}
