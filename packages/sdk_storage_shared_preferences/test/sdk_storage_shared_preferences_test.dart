import 'package:sdk_storage/sdk_storage.dart';
import 'package:sdk_storage_shared_preferences/sdk_storage_shared_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test/test.dart';

void main() {
  late KeyValueStorage storage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});

    final preferences = await SharedPreferences.getInstance();

    storage = SharedPreferencesStorage(preferences);
  });

  test('stores and retrieves string', () async {
    await storage.setString('name', 'Pranav');

    final result = await storage.getString('name');

    expect(result, 'Pranav');
  });

  test('stores and retrieves bool', () async {
    await storage.setBool('enabled', true);

    final result = await storage.getBool('enabled');

    expect(result, isTrue);
  });

  test('stores and retrieves int', () async {
    await storage.setInt('count', 10);

    final result = await storage.getInt('count');

    expect(result, 10);
  });

  test('stores and retrieves double', () async {
    await storage.setDouble('price', 99.99);

    final result = await storage.getDouble('price');

    expect(result, 99.99);
  });

  test('stores and retrieves string list', () async {
    await storage.setStringList(
      'items',
      ['one', 'two', 'three'],
    );

    final result = await storage.getStringList('items');

    expect(
      result,
      ['one', 'two', 'three'],
    );
  });

  test('checks whether key exists', () async {
    await storage.setString('name', 'Pranav');

    expect(
      await storage.containsKey('name'),
      isTrue,
    );

    expect(
      await storage.containsKey('unknown'),
      isFalse,
    );
  });

  test('removes a value', () async {
    await storage.setString('name', 'Pranav');

    await storage.remove('name');

    expect(
      await storage.getString('name'),
      isNull,
    );

    expect(
      await storage.containsKey('name'),
      isFalse,
    );
  });

  test('clears all values', () async {
    await storage.setString('name', 'Pranav');
    await storage.setBool('enabled', true);
    await storage.setInt('count', 10);

    await storage.clear();

    expect(
      await storage.containsKey('name'),
      isFalse,
    );

    expect(
      await storage.containsKey('enabled'),
      isFalse,
    );

    expect(
      await storage.containsKey('count'),
      isFalse,
    );
  });
}