import 'package:gradia/core/shared/models/cart_courses_list_model.dart';
import 'package:gradia/core/shared/models/cart_courses_model.dart';
import 'package:gradia/core/shared/models/user_token_model.dart';
import 'package:gradia/features/settings/data/models/setting_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_localized_name_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_response_data_profile_pic_model.dart';
import 'package:gradia/features/splash/data/models/user_profile_university_faculty_specializations_model.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  HiveHelper._();

  /// Boxes
  static const String _cart = "cart";
  static const String _user = "user";
  static const String _token = "token";
  static const String _setting = "setting";
  static const String _userCart = "userCart";
  static const String _userData = "userData";
  static const String _userToken = "userToken";
  static const String _userSetting = "userSetting";

  /// Initialization
  static Future<void> init() async {
    await Hive.initFlutter();

    /// Register Adapters
    Hive.registerAdapter(SettingModelAdapter());
    Hive.registerAdapter(UserTokenModelAdapter());
    Hive.registerAdapter(CartCoursesModelAdapter());
    Hive.registerAdapter(CartCoursesListModelAdapter());
    Hive.registerAdapter(UserProfileResponseDataModelAdapter());
    Hive.registerAdapter(UserProfileResponseDataProfilePicModelAdapter());
    Hive.registerAdapter(UserProfileResponseDataLocalizedNameModelAdapter());
    Hive.registerAdapter(UserProfileUniversityFacultySpecializationsModelAdapter());

    /// Open Boxes
    await Hive.openBox<SettingModel>(_userSetting);
    await Hive.openBox<UserTokenModel>(_userToken);
    await Hive.openBox<CartCoursesListModel>(_userCart);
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

  /// User Cart Handle
  static Box<CartCoursesListModel> get _userCartBox => Hive.box<CartCoursesListModel>(_userCart);

  // Read
  static CartCoursesListModel get cart {
    final stored = _userCartBox.get(_cart);
    if (stored != null) return stored;
    final emptyCart = CartCoursesListModel(courses: []);
    _userCartBox.put(_cart, emptyCart);
    return emptyCart;
  }

  // Write
  static Future<void> saveToCart(CartCoursesModel course) async {
    CartCoursesListModel cartData = cart;
    cartData.courses.add(course);
    await _userCartBox.put(_cart, cartData);
  }

  // Delete
  static Future<void> removeFromCart(String courseId) async {
    CartCoursesListModel cartData = cart;
    cartData.courses.removeWhere((course) => course.id == courseId);
    await _userCartBox.put(_cart, cartData);
  }

  static Future<void> clearCart() async => await _userCartBox.delete(_cart);

  /// Setting Handle
  static Box<SettingModel> get _userSettingBox => Hive.box<SettingModel>(_userSetting);

  // Read
  static SettingModel? get setting => _userSettingBox.get(_setting);

  // Write
  static Future<void> saveSetting(SettingModel model) async => await _userSettingBox.put(_setting, model);

  // Delete
  static Future<void> clearSetting() async => await _userSettingBox.delete(_setting);
}
