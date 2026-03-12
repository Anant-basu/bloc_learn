
import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static late SharedPreferences prefs;

  static const _accessTokenKey = "access_token";
  static const _refreshTokenKey = "refresh_token";
  static const _name = "user_name";
  static const _lastName = "lastName";
  static const _id = "id";
  static const _imageUrl = "image_url";

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveLoginData({
    required String accessToken,
    required String refreshToken,
    required String name,
    required int id,
    required String imageUrl,
  }) async {
    await prefs.setString(_accessTokenKey, accessToken);
    await prefs.setString(_refreshTokenKey, refreshToken);
    await prefs.setString(_name, name);
    await prefs.setInt(_id, id);
    await prefs.setString(_imageUrl, imageUrl);
  }

  static String? getAccessToken() {
    return prefs.getString(_accessTokenKey);
  }

  static String? getString(String key) {
    return prefs.getString(key);
  }

  static int? getInt(String key) {
    return prefs.getInt(key);
  }

  static bool? getBool(String key) {
    return prefs.getBool(key);
  }

  static bool isLoggedIn() {
    final token = getString(_accessTokenKey);
    return token != null && token.isNotEmpty;
  }

  static String? getKey(String key) {
    return prefs.getString(key);
  }
  static String? getRefreshToken() {
    return prefs.getString(_refreshTokenKey);
  }

  static int? getUserId() {
    return prefs.getInt(_id);
  }

  static Future<void> clearAll() async {
    await prefs.clear();
  }
}
