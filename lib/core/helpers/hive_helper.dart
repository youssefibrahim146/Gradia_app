import 'package:gradia/core/shared/models/user_token_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  HiveHelper._();

  /// Boxes
  static const String _user = "user";
  static const String _token = "token";
  static const String _userData = "userData";
  static const String _userToken = "userToken";

  /// Initialization
  static Future<void> init() async {
    await Hive.initFlutter();

    /// Register Adapters
    Hive.registerAdapter(UserTokenModelAdapter());
    Hive.registerAdapter(UserProfileResponseDataModelAdapter());
    Hive.registerAdapter(UserProfileResponseDataLocalizedNameModelAdapter());

    /// Open Boxes
    await Hive.openBox<UserTokenModel>(_userToken);
    await Hive.openBox<UserProfileResponseDataModel>(_userData);
  }

  /// User Token Handle
  static Box<UserTokenModel> get _userTokenBox => Hive.box<UserTokenModel>(_userToken);

  // Read
  static UserTokenModel? get token => _userTokenBox.get(_token);

  // Write
  static Future<void> saveToken(UserTokenModel model) async => await _userTokenBox.put(_token, model);

  // Delete
  static Future<void> clearToken() async => await _userTokenBox.delete(_token);

  /// User Data Handle
  static Box<UserProfileResponseDataModel> get _userDataBox => Hive.box<UserProfileResponseDataModel>(_userData);

  // Read
  static UserProfileResponseDataModel? get user => _userDataBox.get(_user);

  // Write
  static Future<void> saveUser(UserProfileResponseDataModel model) async => await _userDataBox.put(_user, model);

  // Delete
  static Future<void> clearUser() async => await _userDataBox.delete(_user);
}
