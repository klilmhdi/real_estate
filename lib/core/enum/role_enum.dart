import 'package:hive/hive.dart';

enum RoleEnum { customer, agent, admin }

extension UserRoleExtension on RoleEnum {
  String get name {
    switch (this) {
      case RoleEnum.customer:
        return 'customer';
      case RoleEnum.agent:
        return 'agent';
      case RoleEnum.admin:
        return 'admin';
    }
  }

  static RoleEnum fromString(String? role) {
    switch (role) {
      case 'agent':
        return RoleEnum.agent;
      case 'admin':
        return RoleEnum.admin;
      default:
        return RoleEnum.customer;
    }
  }
}

// ✅ أنشئ Adapter لـ RoleEnum
class RoleEnumAdapter extends TypeAdapter<RoleEnum> {
  @override
  final int typeId = 1; // استخدم typeId مختلف

  @override
  RoleEnum read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return RoleEnum.customer;
      case 1:
        return RoleEnum.agent;
      case 2:
        return RoleEnum.admin;
      default:
        return RoleEnum.customer;
    }
  }

  @override
  void write(BinaryWriter writer, RoleEnum obj) {
    switch (obj) {
      case RoleEnum.customer:
        writer.writeByte(0);
        break;
      case RoleEnum.agent:
        writer.writeByte(1);
        break;
      case RoleEnum.admin:
        writer.writeByte(2);
        break;
    }
  }
}