import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  CacheHelper._();
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<bool> setUsers({
    required String key,
    required dynamic value,
  }) async {
    return await prefs.setStringList(key, value);
  }

  static Future<List<String>?> getUsers({required String key}) async {
    return prefs.getStringList(key);
  }

  static Future<bool> setCurrentUser({
    required String key,
    required dynamic value,
  }) async {
    return await prefs.setString(key, value);
  }

  static Future<bool> removeCurrentUser({required String key}) async {
    return await prefs.remove(key);
  }

  static Future<String?> getCurrentUser({required String key}) async {
    return prefs.getString(key);
  }
}
