import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  SharedPrefHelper._();

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static bool? getBool({required String key}) => _prefs?.getBool(key);

  static String? getString({required String key}) => _prefs?.getString(key);

  static Future<void> setData({required String key, required Object value}) async {
    final prefs = _prefs;
    if (prefs == null) {
      return;
    }

    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    }
  }

  static Future<void> remove({required String key}) async {
    await _prefs?.remove(key);
  }
}
