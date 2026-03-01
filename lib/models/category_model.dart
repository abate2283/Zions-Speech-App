import 'package:hive/hive.dart';
import 'item_model.dart';

part 'category_model.g.dart';

@HiveType(typeId: 2)
class CategoryModel extends HiveObject {

  @HiveField(0)
  final String name;

  @HiveField(1)
  final String icon;

  @HiveField(2)
  final List<ItemModel> items;

  CategoryModel({
    required this.name,
    required this.icon,
    required this.items,
  });
}