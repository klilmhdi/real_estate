import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:real_estate/core/enum/gender_enum.dart';
import 'package:real_estate/core/enum/role_enum.dart';
import 'package:real_estate/core/services/hive_service.dart';
import 'package:real_estate/core/services/shared_preferences_service.dart';
import 'package:real_estate/features/data/entity/user_entity.dart';
import 'package:real_estate/features/data/model/user_model.dart';

import '../../../../../core/services/image_services.dart';

part 'signup_as_customer_state.dart';

class SignupAsCustomerCubit extends HydratedCubit<SignupAsCustomerState> {
  SignupAsCustomerCubit() : super(SignupAsCustomerInitial()) {
    _initHive();
  }

  final HiveService _hiveService = HiveService();
  final ImageService _imageService = ImageService();

  String? _email;
  String? _password;
  String? _phone;
  String? _fullName;
  GenderEnum? _gender;
  String? _country;
  String? _city;
  String? _bio;
  File? _profileImage;

  void changeStep(int step, {String? email, String? phone}) {
    if (email != null) _email = email;
    if (phone != null) _phone = phone;

    emit(StepChanged(currentStep: step, email: _email ?? '', phone: _phone));
  }

  Future<void> _initHive() async {
    try {
      await _hiveService.init();
      debugPrint('✅ Hive initialized successfully');
    } catch (e) {
      debugPrint('❌ Hive initialization failed: $e');
    }
  }

  void saveBasicInfo({required String email, required String password, required String phone}) {
    _email = email;
    _password = password;
    _phone = phone;

    emit(StepChanged(currentStep: 1, email: email, phone: phone));
  }

  // void saveBasicInfo({required String email, required String password, required String phone}) {
  //   _email = email;
  //   _password = password;
  //   _phone = phone;
  //
  //   emit(StepChanged(currentStep: 1, email: email, phone: phone));
  // }

  // إرسال OTP
  Future<void> sendOTP() async {
    if (_email == null) {
      emit(const SignupAsCustomerError('Email is required'));
      return;
    }

    emit(SignupAsCustomerLoading());

    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(OTPSent(_email!, DateTime.now()));
    } catch (e) {
      emit(SignupAsCustomerError('Failed to send OTP: $e'));
    }
  }

  // التحقق من OTP
  // Future<void> verifyOTP(String otpCode) async {
  //   emit(SignupAsCustomerLoading());
  //
  //   try {
  //     // محاكاة التحقق من OTP
  //     await Future.delayed(const Duration(seconds: 1));
  //
  //     if (otpCode == '1234') {
  //       // كود تجريبي للاختبار
  //       emit(const OTPVerified());
  //       emit(StepChanged(currentStep: 2, email: _email ?? '', phone: _phone));
  //     } else {
  //       emit(const SignupAsCustomerError('Invalid OTP code'));
  //     }
  //   } catch (e) {
  //     emit(SignupAsCustomerError('Failed to verify OTP: $e'));
  //   }
  // }

  void verifyOTP(String otpCode) async {
    print('🔐 verifyOTP called with code: $otpCode');

    try {
      emit(SignupAsCustomerLoading());
      debugPrint('🔄 State: SignupAsCustomerLoading');

      await Future.delayed(Duration(seconds: 1));

      if (otpCode.length == 4 && otpCode == '1234') {
        emit(OTPVerified());
        debugPrint('✅ State: OTPVerified');
        emit(StepChanged(currentStep: 2, email: _email ?? "email@email.co", phone: _phone));
        debugPrint('🚀 State: StepChanged(2) emitted!');
      } else {
        emit(SignupAsCustomerError('Invalid OTP code'));
        debugPrint('❌ State: SignupAsCustomerError - Invalid OTP');
      }
    } catch (e) {
      emit(SignupAsCustomerError(e.toString()));
      print('💥 State: SignupAsCustomerError - $e');
    }
  }

  void saveProfileInfo({
    required String fullName,
    required GenderEnum gender,
    String? country,
    String? city,
    String? bio,
  }) {
    _fullName = fullName;
    _gender = gender;
    _country = country;
    _city = city;
    _bio = bio;

    emit(StepChanged(currentStep: 2, email: _email ?? '', phone: _phone));
  }

  // اختيار صورة من المعرض
  Future<void> pickImageFromGallery(BuildContext context) async {
    emit(const ImageLoading());

    try {
      final File? imageFile = await _imageService.pickImageFromGallery(context, shouldCrop: true);

      if (imageFile != null) {
        _profileImage = imageFile;
        emit(ImagePicked(imageFile));
      } else {
        emit(const SignupAsCustomerInitial());
      }
    } catch (e) {
      emit(ImageError('Failed to pick image: $e'));
    }
  }

  Future<void> pickImageFromCamera(BuildContext context) async {
    emit(const ImageLoading());

    try {
      final File? imageFile = await _imageService.pickImageFromCamera(context, shouldCrop: true);

      if (imageFile != null) {
        _profileImage = imageFile;
        emit(ImagePicked(imageFile));
      } else {
        emit(const SignupAsCustomerInitial());
      }
    } catch (e) {
      emit(ImageError('Failed to capture image: $e'));
    }
  }

  Future<void> completeSignup() async {
    if (_email == null || _fullName == null || _gender == null) {
      emit(const SignupAsCustomerError('Required fields are missing'));
      return;
    }

    emit(SignupAsCustomerLoading());

    try {
      await Future.delayed(const Duration(seconds: 2));
      final user = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: _email!,
        name: _fullName!,
        country: _country,
        city: _city,
        bio: _bio ?? '',
        gender: _gender!,
        role: RoleEnum.customer,
        isVerified: false,
        picture: _profileImage?.path,
      );

      final userEntity = user.toEntity();
      await _hiveService.saveUser(userEntity);
      await SharedPrefer().setUserLoggedIn(isLoggedIn: true);
      await SharedPrefer().setUserId(userId: user.id!);
      await SharedPrefer().setUserEmail(email: user.email);
      await SharedPrefer().setUserName(name: user.name);

      _clearTemporaryData();

      emit(SignupAsCustomerSuccess(userEntity));
    } catch (e) {
      emit(SignupAsCustomerError('Signup failed: $e'));
    }
  }

  void clearImage() {
    _profileImage = null;
    emit(const SignupAsCustomerInitial());
  }

  void _clearTemporaryData() {
    _email = null;
    _password = null;
    _phone = null;
    _fullName = null;
    _gender = null;
    _country = null;
    _city = null;
    _bio = null;
    _profileImage = null;
  }

  @override
  SignupAsCustomerState? fromJson(Map<String, dynamic> json) {
    try {
      final type = json['type'] as String;

      switch (type) {
        case 'SignupStepChanged':
          return StepChanged(
            currentStep: json['currentStep'] as int,
            email: json['email'] as String,
            phone: json['phone'] as String?,
          );
        case 'OTPSent':
          return OTPSent(json['email'] as String, DateTime.parse(json['sentAt'] as String));
        case 'OTPVerified':
          return const OTPVerified();
        case 'SignupInitial':
        default:
          return const SignupAsCustomerInitial();
      }
    } catch (e) {
      return const SignupAsCustomerInitial();
    }
  }

  @override
  Map<String, dynamic>? toJson(SignupAsCustomerState state) {
    if (state is StepChanged) {
      return {
        'type': 'SignupStepChanged',
        'currentStep': state.currentStep,
        'email': state.email,
        'phone': state.phone,
      };
    } else if (state is OTPSent) {
      return {'type': 'OTPSent', 'email': state.email, 'sentAt': state.sentAt.toIso8601String()};
    } else if (state is OTPVerified) {
      return {'type': 'OTPVerified'};
    } else {
      return {'type': 'SignupInitial'};
    }
  }
}
