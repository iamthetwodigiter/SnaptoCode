import 'package:hive_flutter/hive_flutter.dart';
import 'package:snaptocode/core/constants/enums.dart';

part 'snippet_model.g.dart';

@HiveType(typeId: 0)
class SnippetModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String code;
  @HiveField(3)
  final Framework framework;
  @HiveField(4)
  final StylingLibrary styling;
  @HiveField(5)
  final IconSet iconSet;
  @HiveField(6)
  final DateTime createdAt;
  @HiveField(7)
  final String localImagePath;
  @HiveField(8)
  final String? generatedTitle;
  @HiveField(9)
  final String? markdownPath;

  SnippetModel({
    required this.id,
    required this.title,
    required this.code,
    required this.framework,
    required this.styling,
    required this.iconSet,
    required this.createdAt,
    required this.localImagePath,
    this.generatedTitle,
    this.markdownPath,
  });
}
