import 'package:gradia/core/shared/models/user_token_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  HiveHelper._();

  /// Boxes
  static const String _token = "token";
  static const String _userData = "userData";

  /// Initialization
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserTokenModelAdapter());
    await Hive.openBox<UserTokenModel>(_userData);
  }

  /// User Data Handle
  static Box<UserTokenModel> get _userDataBox => Hive.box<UserTokenModel>(_userData);

  // Read
  static UserTokenModel? get token => _userDataBox.get(_token);

  // Write
  static Future<void> saveToken(UserTokenModel model) async => await _userDataBox.put(_token, model);

  // Delete
  static Future<void> clearToken() async => await _userDataBox.delete(_token);
}
