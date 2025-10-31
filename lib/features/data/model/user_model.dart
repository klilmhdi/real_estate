import 'package:equatable/equatable.dart';
import 'package:real_estate/core/enum/gender_enum.dart';
import 'package:real_estate/core/enum/role_enum.dart';
import 'package:real_estate/features/data/entity/user_entity.dart';

class UserModel extends Equatable {
  final String? id;
  final String email;
  final String name;
  final String? picture;
  final String? country;
  final String? city;
  final String? token;
  final String bio;
  final RoleEnum role;
  final GenderEnum gender;
  final bool isVerified;

  const UserModel({
    this.id,
    required this.email,
    required this.name,
    this.picture,
    this.country,
    this.city,
    this.token,
    this.bio = '',
    this.role = RoleEnum.customer,
    this.gender = GenderEnum.male,
    this.isVerified = false,
  });

  static var empty = const UserModel(
    id: '',
    email: '',
    name: '',
    picture: '',
    country: '',
    city: '',
    token: '',
    bio: '',
    role: RoleEnum.customer,
    gender: GenderEnum.male,
    isVerified: false,
  );

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? picture,
    String? country,
    String? city,
    String? token,
    String? bio,
    RoleEnum? role,
    GenderEnum? gender,
    bool? isVerified,
  }) => UserModel(
    id: id ?? this.id,
    email: email ?? this.email,
    name: name ?? this.name,
    picture: picture ?? this.picture,
    country: country ?? this.country,
    city: city ?? this.city,
    token: token ?? this.token,
    bio: bio ?? this.bio,
    role: role ?? this.role,
    gender: gender ?? this.gender,
    isVerified: isVerified ?? this.isVerified,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id']?.toString(),
    email: json['email'] ?? '',
    name: json['name'] ?? '',
    picture: json['picture'],
    country: json['country'],
    city: json['city'],
    token: json['token'],
    bio: json['bio'] ?? '',
    role: UserRoleExtension.fromString(json['role']),
    gender: GenderExtension.fromString(json['gender']),
    isVerified: json['isVerified'] ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'name': name,
    'picture': picture,
    'country': country,
    'city': city,
    'token': token,
    'bio': bio,
    'role': role.name,
    'gender': gender.name,
    'isVerified': isVerified,
  };

  UserEntity toEntity() => UserEntity(
    id: id,
    email: email,
    name: name,
    picture: picture,
    country: country,
    city: city,
    token: token,
    bio: bio,
    role: role,
    gender: gender,
    isVerified: isVerified,
  );

  static UserModel fromEntity(UserEntity entity) => UserModel(
    id: entity.id,
    email: entity.email,
    name: entity.name,
    picture: entity.picture,
    country: entity.country,
    city: entity.city,
    token: entity.token,
    bio: entity.bio,
    role: entity.role,
    gender: entity.gender,
    isVerified: entity.isVerified,
  );

  bool get isEmpty => this == UserModel.empty;

  bool get isNotEmpty => this != UserModel.empty;

  @override
  List<Object?> get props => [id, email, name, picture, country, city, token, bio, role, gender, isVerified];
}
