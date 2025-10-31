import 'package:hive/hive.dart';

enum GenderEnum { male, female }

extension GenderExtension on GenderEnum {
  String get value {
    switch (this) {
      case GenderEnum.male:
        return 'male';
      case GenderEnum.female:
        return 'female';
    }
  }

  static GenderEnum fromString(String? gender) {
    switch (gender) {
      case 'female':
        return GenderEnum.female;
      default:
        return GenderEnum.male;
    }
  }
}

// ✅ أنشئ Adapter لـ GenderEnum
class GenderEnumAdapter extends TypeAdapter<GenderEnum> {
  @override
  final int typeId = 2; // استخدم typeId مختلف

  @override
  GenderEnum read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return GenderEnum.male;
      case 1:
        return GenderEnum.female;
      default:
        return GenderEnum.male;
    }
  }

  @override
  void write(BinaryWriter writer, GenderEnum obj) {
    switch (obj) {
      case GenderEnum.male:
        writer.writeByte(0);
        break;
      case GenderEnum.female:
        writer.writeByte(1);
        break;
    }
  }
}