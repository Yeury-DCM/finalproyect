import 'package:hive_flutter/hive_flutter.dart';
import 'package:finalproyect/core/constants/app_constants.dart';
import 'package:finalproyect/data/models/transaction_model.dart';
import 'package:finalproyect/data/models/category_model.dart';

class LocalStorageRepository {
  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TransactionAdapter());
    Hive.registerAdapter(CategoryAdapter());
    
    await Hive.openBox<Transaction>(AppConstants.transactionBox);
    await Hive.openBox<Category>(AppConstants.categoryBox);
    await Hive.openBox(AppConstants.settingsBox);
  }

  Box<Transaction> get transactionBox => Hive.box<Transaction>(AppConstants.transactionBox);
  Box<Category> get categoryBox => Hive.box<Category>(AppConstants.categoryBox);
  Box get settingsBox => Hive.box(AppConstants.settingsBox);

  // Transaction Methods
  Future<void> addTransaction(Transaction transaction) async {
    await transactionBox.put(transaction.id, transaction);
  }

  Future<void> updateTransaction(Transaction transaction) async {
    await transaction.save();
  }

  Future<void> deleteTransaction(String id) async {
    await transactionBox.delete(id);
  }

  List<Transaction> getAllTransactions() {
    return transactionBox.values.toList();
  }

  // Category Methods
  Future<void> addCategory(Category category) async {
    await categoryBox.put(category.id, category);
  }

  Future<void> updateCategory(Category category) async {
    await category.save();
  }

  Future<void> deleteCategory(String id) async {
    await categoryBox.delete(id);
  }

  List<Category> getAllCategories() {
    return categoryBox.values.toList();
  }
  
  // Settings Methods
  Future<void> saveThemeMode(bool isDark) async {
    await settingsBox.put('isDark', isDark);
  }
  
  bool getThemeMode() {
    return settingsBox.get('isDark', defaultValue: false);
  }

  Future<void> saveMonthlyBudget(double amount) async {
    await settingsBox.put('monthlyBudget', amount);
  }

  double getMonthlyBudget() {
    return settingsBox.get('monthlyBudget', defaultValue: 0.0);
  }
}
