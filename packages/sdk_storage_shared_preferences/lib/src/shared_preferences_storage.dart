import 'package:shared_preferences/shared_preferences.dart';
import 'package:sdk_storage/sdk_storage.dart';

/// SharedPreferences implementation of [KeyValueStorage].
///
/// This class adapts the Flutter SharedPreferences API to the
/// storage abstraction defined by sdk_storage.
class SharedPreferencesStorage implements KeyValueStorage {
  final SharedPreferences _preferences;

  const SharedPreferencesStorage(this._preferences);

  @override
  Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  @override
  Future<String?> getString(String key) async {
    return _preferences.getString(key);
  }

  @override
  Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  @override
  Future<bool?> getBool(String key) async {
    return _preferences.getBool(key);
  }

  @override
  Future<void> setInt(String key, int value) async {
    await _preferences.setInt(key, value);
  }

  @override
  Future<int?> getInt(String key) async {
    return _preferences.getInt(key);
  }

  @override
  Future<void> setDouble(String key, double value) async {
    await _preferences.setDouble(key, value);
  }

  @override
  Future<double?> getDouble(String key) async {
    return _preferences.getDouble(key);
  }

  @override
  Future<void> setStringList(
      String key,
      List<String> value,
      ) async {
    await _preferences.setStringList(key, value);
  }

  @override
  Future<List<String>?> getStringList(String key) async {
    return _preferences.getStringList(key);
  }

  @override
  Future<bool> containsKey(String key) async {
    return _preferences.containsKey(key);
  }

  @override
  Future<void> remove(String key) async {
    await _preferences.remove(key);
  }

  @override
  Future<void> clear() async {
    await _preferences.clear();
  }
}