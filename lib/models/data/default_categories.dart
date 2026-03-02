import 'package:flutter/material.dart';
import '../category_model.dart';
import '../item_model.dart';

List<CategoryModel> defaultCategories = [

  CategoryModel(
    name: "Food",
    iconPath: "🍎",
    colorValue: Colors.red.value,
    items: [
      ItemModel(label: "Apple", image: "assets/images/apple.png", audio: ""),
      ItemModel(label: "Water", image: "assets/images/water.png", audio: ""),
      ItemModel(label: "Banana", image: "assets/images/banana.png", audio: ""),
    ],
  ),

  CategoryModel(
    name: "Needs",
    iconPath: "🚽",
    colorValue: Colors.blue.value,
    items: [
      ItemModel(label: "Help", image: "assets/images/help.png", audio: ""),
      ItemModel(label: "Toilet", image: "assets/images/toilet.png", audio: ""),
      ItemModel(label: "Potty", image: "assets/images/potty.png", audio: ""),
    ],
  ),

  CategoryModel(
    name: "Family",
    iconPath: "👨‍👩‍👧",
    colorValue: Colors.green.value,
    items: [
      ItemModel(label: "Daddy", image: "assets/images/daddy.png", audio: ""),
      ItemModel(label: "Mommy", image: "assets/images/mommy.png", audio: ""),
      ItemModel(label: "Angel", image: "assets/images/sister.png", audio: ""),
    ],
  ),

  CategoryModel(
    name: "Emotions",
    iconPath: "😊",
    colorValue: Colors.orange.value,
    items: [
      ItemModel(label: "Happy", image: "assets/images/happy.png", audio: ""),
      ItemModel(label: "Sad", image: "assets/images/sad.png", audio: ""),
    ],
  ),

  CategoryModel(
    name: "School",
    iconPath: "🏫",
    colorValue: Colors.purple.value,
    items: [
      ItemModel(label: "Teacher", image: "assets/images/teacher.png", audio: ""),
      ItemModel(label: "Classroom", image: "assets/images/class.png", audio: ""),
      ItemModel(label: "Homework", image: "assets/images/homework.png", audio: ""),
    ],
  ),

];