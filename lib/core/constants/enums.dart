import 'package:hive_flutter/hive_flutter.dart';

part 'enums.g.dart';

@HiveType(typeId: 1)
enum Framework {
  @HiveField(0)
  flutter,
  @HiveField(1)
  react,
  @HiveField(2)
  angular,
  @HiveField(3)
  vue,
  @HiveField(4)
  reactNative,
  @HiveField(5)
  htmlCss,
}

@HiveType(typeId: 2)
enum StylingLibrary {
  @HiveField(0)
  materialUI,
  @HiveField(1)
  bootstrap,
  @HiveField(2)
  tailwindCSS,
  @HiveField(3)
  chakraUI,
  @HiveField(4)
  antDesign,
}

@HiveType(typeId: 3)
enum IconSet {
  @HiveField(0)
  materialIcons,
  @HiveField(1)
  fontAwesome,
  @HiveField(2)
  ionIcons,
  @HiveField(3)
  featherIcons,
  @HiveField(4)
  heroIcons,
}