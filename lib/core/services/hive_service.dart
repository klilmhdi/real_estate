import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/data/entity/user_entity.dart';

class HiveService {
  static final HiveService _instance = HiveService._internal();

  factory HiveService() => _instance;

  HiveService._internal();

  static const String _userBox = 'user_box';
  static const String _userKey = 'current_user';

  late Box<UserEntity> _box;

  Future<void> init() async {
    final directory = await getApplicationDocumentsDirectory();
    Hive.init(directory.path);

    // if (!Hive.isAdapterRegistered(0)) {
    //   Hive.registerAdapter(UserEntityAdapter());
    // }

    _box = await Hive.openBox<UserEntity>(_userBox);
  }

  Future<void> saveUser(UserEntity user) async {
    await _box.put(_userKey, user);
  }

  UserEntity? getUser() {
    return _box.get(_userKey);
  }

  Future<void> clearUser() async {
    await _box.delete(_userKey);
  }

  Future<void> close() async {
    await _box.close();
  }
}