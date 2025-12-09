// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FrameworkAdapter extends TypeAdapter<Framework> {
  @override
  final int typeId = 1;

  @override
  Framework read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Framework.flutter;
      case 1:
        return Framework.react;
      case 2:
        return Framework.angular;
      case 3:
        return Framework.vue;
      case 4:
        return Framework.reactNative;
      case 5:
        return Framework.htmlCss;
      default:
        return Framework.flutter;
    }
  }

  @override
  void write(BinaryWriter writer, Framework obj) {
    switch (obj) {
      case Framework.flutter:
        writer.writeByte(0);
        break;
      case Framework.react:
        writer.writeByte(1);
        break;
      case Framework.angular:
        writer.writeByte(2);
        break;
      case Framework.vue:
        writer.writeByte(3);
        break;
      case Framework.reactNative:
        writer.writeByte(4);
        break;
      case Framework.htmlCss:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FrameworkAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StylingLibraryAdapter extends TypeAdapter<StylingLibrary> {
  @override
  final int typeId = 2;

  @override
  StylingLibrary read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return StylingLibrary.materialUI;
      case 1:
        return StylingLibrary.bootstrap;
      case 2:
        return StylingLibrary.tailwindCSS;
      case 3:
        return StylingLibrary.chakraUI;
      case 4:
        return StylingLibrary.antDesign;
      default:
        return StylingLibrary.materialUI;
    }
  }

  @override
  void write(BinaryWriter writer, StylingLibrary obj) {
    switch (obj) {
      case StylingLibrary.materialUI:
        writer.writeByte(0);
        break;
      case StylingLibrary.bootstrap:
        writer.writeByte(1);
        break;
      case StylingLibrary.tailwindCSS:
        writer.writeByte(2);
        break;
      case StylingLibrary.chakraUI:
        writer.writeByte(3);
        break;
      case StylingLibrary.antDesign:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StylingLibraryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class IconSetAdapter extends TypeAdapter<IconSet> {
  @override
  final int typeId = 3;

  @override
  IconSet read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return IconSet.materialIcons;
      case 1:
        return IconSet.fontAwesome;
      case 2:
        return IconSet.ionIcons;
      case 3:
        return IconSet.featherIcons;
      case 4:
        return IconSet.heroIcons;
      default:
        return IconSet.materialIcons;
    }
  }

  @override
  void write(BinaryWriter writer, IconSet obj) {
    switch (obj) {
      case IconSet.materialIcons:
        writer.writeByte(0);
        break;
      case IconSet.fontAwesome:
        writer.writeByte(1);
        break;
      case IconSet.ionIcons:
        writer.writeByte(2);
        break;
      case IconSet.featherIcons:
        writer.writeByte(3);
        break;
      case IconSet.heroIcons:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IconSetAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
