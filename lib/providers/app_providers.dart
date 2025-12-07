import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:finalproyect/data/repositories/local_storage_repository.dart';
import 'package:finalproyect/data/models/transaction_model.dart';
import 'package:finalproyect/data/models/category_model.dart';

part 'app_providers.g.dart';

// Repository Provider
@Riverpod(keepAlive: true)
LocalStorageRepository localStorageRepository(Ref ref) {
  return LocalStorageRepository();
}

// Transactions Provider
@riverpod
class Transactions extends _$Transactions {
  @override
  List<Transaction> build() {
    final repository = ref.watch(localStorageRepositoryProvider);
    return repository.getAllTransactions();
  }

  Future<void> addTransaction(Transaction transaction) async {
    final repository = ref.read(localStorageRepositoryProvider);
    await repository.addTransaction(transaction);
    state = repository.getAllTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    final repository = ref.read(localStorageRepositoryProvider);
    await repository.deleteTransaction(id);
    state = repository.getAllTransactions();
  }
  
  Future<void> updateTransaction(Transaction transaction) async {
    final repository = ref.read(localStorageRepositoryProvider);
    await repository.updateTransaction(transaction);
    state = repository.getAllTransactions();
  }
}

// Categories Provider
@riverpod
class Categories extends _$Categories {
  @override
  List<Category> build() {
    final repository = ref.watch(localStorageRepositoryProvider);
    final categories = repository.getAllCategories();
    
    if (categories.isEmpty) {
      _seedDefaultCategories();
      return repository.getAllCategories();
    }
    
    return categories;
  }

  Future<void> _seedDefaultCategories() async {
    final repository = ref.read(localStorageRepositoryProvider);
    
    final defaults = [
      Category(name: 'Salario', iconName: 'wallet', colorValue: 0xFF4CAF50, type: 'income'),
      Category(name: 'Comida', iconName: 'utensils', colorValue: 0xFFF44336, type: 'expense'),
      Category(name: 'Transporte', iconName: 'bus', colorValue: 0xFF2196F3, type: 'expense'),
      Category(name: 'Entretenimiento', iconName: 'gamepad2', colorValue: 0xFF9C27B0, type: 'expense'),
      Category(name: 'Salud', iconName: 'heart', colorValue: 0xFFE91E63, type: 'expense'),
      Category(name: 'Educación', iconName: 'graduationCap', colorValue: 0xFFFF9800, type: 'expense'),
    ];

    for (var category in defaults) {
      await repository.addCategory(category);
    }
    
    state = repository.getAllCategories();
  }

  Future<void> addCategory(Category category) async {
    final repository = ref.read(localStorageRepositoryProvider);
    await repository.addCategory(category);
    state = repository.getAllCategories();
  }

  Future<void> deleteCategory(String id) async {
    final repository = ref.read(localStorageRepositoryProvider);
    await repository.deleteCategory(id);
    state = repository.getAllCategories();
  }
}

// Theme Mode Provider
@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  bool build() {
    final repository = ref.watch(localStorageRepositoryProvider);
    return repository.getThemeMode();
  }

  Future<void> toggleTheme() async {
    final repository = ref.read(localStorageRepositoryProvider);
    final newMode = !state;
    await repository.saveThemeMode(newMode);
    state = newMode;
  }
}

// Budget Provider
@riverpod
class BudgetNotifier extends _$BudgetNotifier {
  @override
  double build() {
    final repository = ref.watch(localStorageRepositoryProvider);
    return repository.getMonthlyBudget();
  }

  Future<void> setBudget(double amount) async {
    final repository = ref.read(localStorageRepositoryProvider);
    await repository.saveMonthlyBudget(amount);
    state = amount;
  }
}
