import 'package:hive/hive.dart';
import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../models/category_model.dart';

class DatabaseService {
  static Future<void> seedDatabaseIfEmpty(
      Map<String, Map<String, dynamic>> allCategories) async {

    final box = Hive.box<CategoryModel>('categories');

    if (box.isNotEmpty) return; // already seeded

    for (var entry in allCategories.entries) {
      final categoryName = entry.key;
      final data = entry.value;

      final items = (data['items'] as List)
          .map((item) => ItemModel(
        label: item['label'],
        image: item['image'],
        audio: '',
      ))
          .toList();


      final category = CategoryModel(
        name: categoryName,
        colorValue: (data['color'] as Color).value,
        iconPath: data['icon'],
        items: items,
      );

      await box.add(category);
    }
  }
}