import 'key_value_storage.dart';

class MemoryStorage implements KeyValueStorage {
  final Map<String, Object?> _storage = {};

  @override
  Future<void> setString(
      String key,
      String value,
      ) async {
    _storage[key] = value;
  }

  @override
  Future<String?> getString(
      String key,
      ) async {
    return _storage[key] as String?;
  }

  @override
  Future<void> setBool(
      String key,
      bool value,
      ) async {
    _storage[key] = value;
  }

  @override
  Future<bool?> getBool(
      String key,
      ) async {
    return _storage[key] as bool?;
  }

  @override
  Future<void> setInt(
      String key,
      int value,
      ) async {
    _storage[key] = value;
  }

  @override
  Future<int?> getInt(
      String key,
      ) async {
    return _storage[key] as int?;
  }

  @override
  Future<void> setDouble(
      String key,
      double value,
      ) async {
    _storage[key] = value;
  }

  @override
  Future<double?> getDouble(
      String key,
      ) async {
    return _storage[key] as double?;
  }

  @override
  Future<void> setStringList(
      String key,
      List<String> value,
      ) async {
    _storage[key] = List<String>.from(value);
  }

  @override
  Future<List<String>?> getStringList(
      String key,
      ) async {
    final value = _storage[key];

    if (value == null) {
      return null;
    }

    return List<String>.from(value as List<String>);
  }

  @override
  Future<bool> containsKey(
      String key,
      ) async {
    return _storage.containsKey(key);
  }

  @override
  Future<void> remove(
      String key,
      ) async {
    _storage.remove(key);
  }

  @override
  Future<void> clear() async {
    _storage.clear();
  }
}