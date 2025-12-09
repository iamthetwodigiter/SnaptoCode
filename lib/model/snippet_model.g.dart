// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snippet_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SnippetModelAdapter extends TypeAdapter<SnippetModel> {
  @override
  final int typeId = 0;

  @override
  SnippetModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SnippetModel(
      id: fields[0] as String,
      title: fields[1] as String,
      code: fields[2] as String,
      framework: fields[3] as Framework,
      styling: fields[4] as StylingLibrary,
      iconSet: fields[5] as IconSet,
      createdAt: fields[6] as DateTime,
      localImagePath: fields[7] as String,
      generatedTitle: fields[8] as String?,
      markdownPath: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, SnippetModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.code)
      ..writeByte(3)
      ..write(obj.framework)
      ..writeByte(4)
      ..write(obj.styling)
      ..writeByte(5)
      ..write(obj.iconSet)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.localImagePath)
      ..writeByte(8)
      ..write(obj.generatedTitle)
      ..writeByte(9)
      ..write(obj.markdownPath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SnippetModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
