import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/services/shared_preferences_service.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  // ✅ دالة تسجيل الدخول
  Future<void> login({required String email, required String password}) async {
    // emit(SignupAsCustomerLoading());

    try {
      // محاكاة عملية تسجيل الدخول
      await Future.delayed(const Duration(seconds: 1));

      // هنا رح تتحقق من البريد وكلمة المرور
      // إذا كانت صحيحة، احفظ حالة تسجيل الدخول
      await SharedPrefer().setUserLoggedIn(isLoggedIn: true);
      await SharedPrefer().setUserEmail(email: email);

      // emit(const SignupAsCustomerSuccess());
    } catch (e) {
      // emit(SignupAsCustomerError('Login failed: $e'));
    }
  }

  // ✅ دالة تسجيل الخروج
  Future<void> logout() async {
    await SharedPrefer().logout();
    // await _hiveService.clearUser();
    _clearTemporaryData();
    // emit(const SignupAsCustomerInitial());
  }

  void _clearTemporaryData() {
    // _email = null;
    // _password = null;
    // _phone = null;
    // _fullName = null;
    // _gender = null;
    // _country = null;
    // _city = null;
    // _bio = null;
    // _profileImage = null;
  }
}
