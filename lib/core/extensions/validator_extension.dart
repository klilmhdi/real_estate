import 'package:flutter/cupertino.dart';

extension EmailValidation on String {
  String? validateEmail() {
    if (isEmpty) {
      return 'Please enter your email';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(this)) {
      return 'Please enter a valid email address';
    }

    return null;
  }
}

extension PasswordValidation on String {
  String? validatePassword({int minLength = 6}) {
    if (isEmpty) {
      return 'Please enter your password';
    }

    if (length < minLength) {
      return 'Password must be at least $minLength characters';
    }

    return null;
  }

  String? validateConfirmPassword(String originalPassword) {
    if (isEmpty) {
      return 'Please confirm your password';
    }

    if (this != originalPassword) {
      return 'Passwords do not match';
    }

    return null;
  }
}

extension NameValidation on String {
  String? validateName({String fieldName = 'Name'}) {
    if (isEmpty) {
      return 'Please enter your $fieldName';
    }

    if (length < 2) {
      return '$fieldName must be at least 2 characters';
    }

    final nameRegex = RegExp(r'^[a-zA-Z\s]+$');
    if (!nameRegex.hasMatch(this)) {
      return '$fieldName can only contain letters and spaces';
    }

    return null;
  }

  String? validateFullName() {
    if (isEmpty) {
      return 'Please enter your full name';
    }

    final names = split(' ');
    if (names.length < 2) {
      return 'Please enter both first and last name';
    }

    for (final name in names) {
      if (name.length < 2) {
        return 'Each name part must be at least 2 characters';
      }
    }

    return null;
  }
}

extension PhoneValidation on String {
  String? validatePhoneNumber() {
    if (isEmpty) {
      return 'Please enter your phone number';
    }

    final phoneRegex = RegExp(r'^[\+]?[0-9\s\-\(\)]{10,}$');
    if (!phoneRegex.hasMatch(this)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }
}

extension OTPValidation on String {
  String? validateOTP({int requiredLength = 4}) {
    if (isEmpty) {
      return 'Please enter OTP code';
    }

    if (length != requiredLength) {
      return 'OTP must be $requiredLength digits';
    }

    final otpRegex = RegExp(r'^[0-9]+$');
    if (!otpRegex.hasMatch(this)) {
      return 'OTP can only contain numbers';
    }

    return null;
  }
}

extension RequiredFieldValidation on String? {
  String? validateRequired({String fieldName = 'This field'}) {
    if (this == null || this!.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }
}

extension BioValidation on String {
  String? validateBio({int maxLength = 500}) {
    if (isNotEmpty && length > maxLength) {
      return 'Bio cannot exceed $maxLength characters';
    }
    return null;
  }
}

// Extension للمصادقة العامة للنماذج
extension FormValidation on GlobalKey<FormState> {
  bool validateForm() {
    if (currentState?.validate() ?? false) {
      currentState?.save();
      return true;
    }
    return false;
  }
}
