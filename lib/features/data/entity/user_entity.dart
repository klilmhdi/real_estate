import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:real_estate/core/enum/gender_enum.dart';
import 'package:real_estate/core/enum/role_enum.dart';
part 'user_entity.g.dart';

@HiveType(typeId: 0)
class UserEntity extends Equatable {
  @HiveField(0)
  final String? id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final String bio;

  @HiveField(4)
  final RoleEnum role;

  @HiveField(5)
  final GenderEnum gender;

  @HiveField(6)
  final String? picture;

  @HiveField(7)
  final String? country;

  @HiveField(8)
  final String? city;

  @HiveField(9)
  final String? token;

  @HiveField(10)
  final bool isVerified;

  const UserEntity({
    this.id,
    required this.name,
    required this.email,
    this.picture,
    this.role = RoleEnum.customer,
    this.gender = GenderEnum.male,
    this.isVerified = false,
    this.country,
    this.bio = '',
    this.city,
    this.token,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'picture': picture,
    'role': role.name,
    'token': token,
    'gender': gender.name,
    'country': country,
    'city': city,
    'isVerified': isVerified,
    'bio': bio,
  };

  factory UserEntity.fromJson(Map<String, dynamic> json) => UserEntity(
    id: json['id'] as String? ?? '',
    email: json['email'] as String? ?? '',
    name: json['name'] as String? ?? '',
    picture: json['picture'] as String?,
    role: UserRoleExtension.fromString(json['role']),
    gender: GenderExtension.fromString(json['gender']),
    country: json['country'] as String? ?? '',
    city: json['city'] as String? ?? '',
    token: json['token'] as String?,
    isVerified: json['isVerified'] ?? false,
    bio: json['bio'] as String? ?? '',
  );

  @override
  List<Object?> get props => [id, name, email, picture, role, gender, country, city, isVerified, bio];
}
