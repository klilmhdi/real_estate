import 'package:flutter/cupertino.dart';
import 'package:real_estate/core/enum/primary_keys_enum.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefer {
  SharedPrefer._();

  SharedPreferences? _sharedPreferences;
  static SharedPrefer? _instance;

  /// -> private keys (If i need)
  // static const String _latitudeKey = 'latitude';

  //=========================> Initialize SharedPreferenceController
  factory SharedPrefer() => _instance ??= SharedPrefer._();

  Future<void> initPreferences() async => _sharedPreferences = await SharedPreferences.getInstance();

  T? getValueFor<T>(String key) {
    if (_sharedPreferences == null) {
      throw Exception("SharedPreferences has not been initialized. Call initPreferences() first.");
    }
    if (_sharedPreferences!.containsKey(key)) {
      final value = _sharedPreferences!.get(key);
      if (value is T) {
        return value;
      } else {
        debugPrint("⚠️ Type mismatch for key '$key'. Stored: ${value.runtimeType}, Expected: $T");
      }
    }
    return null;
  }

  Future<bool> setBool({required String key, required bool value}) async =>
      await _sharedPreferences!.setBool(key, value);

  ///=========================> Language in SharedPreference
  Future<bool> setLanguageCode({required String langCode}) async =>
      await _sharedPreferences!.setString(PrimaryKeysEnum.languageCode.name, langCode);

  ///=========================> Themes in SharedPreference
  Future<bool> setTheme({required int themeCurrentIndex}) async =>
      await _sharedPreferences!.setInt(PrimaryKeysEnum.themeCurrentIndex.name, themeCurrentIndex);

  Future<bool> setString({required String key, required String value}) async =>
      await _sharedPreferences!.setString(key, value);

  ///=========================> Check if I login to app
  Future<bool> setUserLoggedIn({required bool isLoggedIn}) async =>
      await _sharedPreferences!.setBool(PrimaryKeysEnum.isLogin.name, isLoggedIn);

  Future<bool> isUserLoggedIn() async => _sharedPreferences!.getBool(PrimaryKeysEnum.isLogin.name) ?? false;

  Future<bool> setUserId({required String userId}) async => await _sharedPreferences!.setString('user_id', userId);

  Future<bool> setUserEmail({required String email}) async => await _sharedPreferences!.setString('user_email', email);

  Future<bool> setUserName({required String name}) async => await _sharedPreferences!.setString('user_name', name);

  String? getUserId() => _sharedPreferences!.getString('user_id');

  String? getUserEmail() => _sharedPreferences!.getString('user_email');

  String? getUserName() => _sharedPreferences!.getString('user_name');

  Future<void> logout() async {
    await _sharedPreferences!.remove(PrimaryKeysEnum.isLogin.name);
    await _sharedPreferences!.remove('user_id');
    await _sharedPreferences!.remove('user_email');
    await _sharedPreferences!.remove('user_name');
  }

  ///=========================> Current index in menu (If i need)
  Future<bool> setMenuCurrentIndex({required int index}) async =>
      await _sharedPreferences!.setInt(PrimaryKeysEnum.menuCurrentIndex.name, index);

  ///=========================> Optional
  Future<bool> setFlutterSdk({required String flutterSdkPath}) async =>
      await _sharedPreferences!.setString(PrimaryKeysEnum.flutterSdkPath.name, flutterSdkPath);

  ///=========================> Clear shared preferences
  void clear() async => _sharedPreferences!.clear();
}
