import 'package:hive/hive.dart';

part 'item_model.g.dart';

@HiveType(typeId: 0)
class ItemModel {

  @HiveField(0)
  String label;

  @HiveField(1)
  String image;

  @HiveField(2)
  String audio;

  ItemModel({
    required this.label,
    required this.image,
    required this.audio,
  });
}