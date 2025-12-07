import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'category_model.g.dart';

@HiveType(typeId: 1)
class Category extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String iconName; // Store icon name to lookup in LucideIcons

  @HiveField(3)
  final int colorValue; // Store color as int

  @HiveField(4)
  final String type; // 'income' or 'expense'

  Category({
    String? id,
    required this.name,
    required this.iconName,
    required this.colorValue,
    required this.type,
  }) : id = id ?? const Uuid().v4();
}
