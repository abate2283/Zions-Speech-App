import 'package:hive/hive.dart';

part 'item_model.g.dart';

@HiveType(typeId: 1)
class ItemModel extends HiveObject {

  @HiveField(0)
  final String label;

  @HiveField(1)
  final String image;

  @HiveField(2)
  final String audio;

  ItemModel({
    required this.label,
    required this.image,
    required this.audio,
  });
}