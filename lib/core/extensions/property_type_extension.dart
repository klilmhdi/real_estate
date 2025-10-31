import '../enum/property_types_enum.dart';

extension PropertyTypeExtension on PropertyType {
  String get title {
    switch (this) {
      case PropertyType.all:
        return "All";
      case PropertyType.house:
        return "House";
      case PropertyType.apartment:
        return "Apartment";
      case PropertyType.villa:
        return "Villa";
    }
  }
}