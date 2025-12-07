// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$localStorageRepositoryHash() =>
    r'1b955be5b6dc2da817638ad5af6394b2c7a5d15f';

/// See also [localStorageRepository].
@ProviderFor(localStorageRepository)
final localStorageRepositoryProvider =
    Provider<LocalStorageRepository>.internal(
  localStorageRepository,
  name: r'localStorageRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$localStorageRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef LocalStorageRepositoryRef = ProviderRef<LocalStorageRepository>;
String _$transactionsHash() => r'4a462afcd5e813d90ec9e94aa3add1a0bda6c2b6';

/// See also [Transactions].
@ProviderFor(Transactions)
final transactionsProvider =
    AutoDisposeNotifierProvider<Transactions, List<Transaction>>.internal(
  Transactions.new,
  name: r'transactionsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$transactionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Transactions = AutoDisposeNotifier<List<Transaction>>;
String _$categoriesHash() => r'2cbd6ac0888267e31a45e82eb629791d56dbe7de';

/// See also [Categories].
@ProviderFor(Categories)
final categoriesProvider =
    AutoDisposeNotifierProvider<Categories, List<Category>>.internal(
  Categories.new,
  name: r'categoriesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$categoriesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Categories = AutoDisposeNotifier<List<Category>>;
String _$themeModeNotifierHash() => r'6e11d04ed76227869655cd917e7818d72694f98f';

/// See also [ThemeModeNotifier].
@ProviderFor(ThemeModeNotifier)
final themeModeNotifierProvider =
    AutoDisposeNotifierProvider<ThemeModeNotifier, bool>.internal(
  ThemeModeNotifier.new,
  name: r'themeModeNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$themeModeNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ThemeModeNotifier = AutoDisposeNotifier<bool>;
String _$budgetNotifierHash() => r'2d34c83a331bdbec2a887694ae4383f93a4c5b94';

/// See also [BudgetNotifier].
@ProviderFor(BudgetNotifier)
final budgetNotifierProvider =
    AutoDisposeNotifierProvider<BudgetNotifier, double>.internal(
  BudgetNotifier.new,
  name: r'budgetNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$budgetNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$BudgetNotifier = AutoDisposeNotifier<double>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
