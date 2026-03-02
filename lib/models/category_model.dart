import 'dart:ui';

import 'package:hive/hive.dart';
import 'item_model.dart';

part 'category_model.g.dart';

@HiveType(typeId: 1)
class CategoryModel {

  @HiveField(0)
  String name;

  @HiveField(1)
  int colorValue;

  @HiveField(2)
  String iconPath;

  @HiveField(3)
  List<ItemModel> items;

  CategoryModel({
    required this.name,
    required this.colorValue,
    required this.iconPath,
    required this.items,
  });

  // Add these getters for your CategoryButton
  String get title => name;                 // allows category.title
  Map<String, dynamic> get data => {       // allows category.data
    'iconPath': iconPath,
    'items': items,
  };

  Color get color => Color(colorValue);    // converts int to Color
}
