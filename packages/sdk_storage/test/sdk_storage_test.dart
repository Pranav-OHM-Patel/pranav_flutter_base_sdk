import 'package:sdk_storage/sdk_storage.dart';
import 'package:test/test.dart';

void main() {
  late KeyValueStorage storage;

  setUp(() {
    storage = MemoryStorage();
  });

  test('stores and retrieves string', () async {
    await storage.setString(
      'name',
      'Pranav',
    );

    final result = await storage.getString('name');

    expect(result, 'Pranav');
  });

  test('stores and retrieves bool', () async {
    await storage.setBool(
      'isLoggedIn',
      true,
    );

    final result = await storage.getBool('isLoggedIn');

    expect(result, isTrue);
  });

  test('stores and retrieves int', () async {
    await storage.setInt(
      'count',
      10,
    );

    final result = await storage.getInt('count');

    expect(result, 10);
  });

  test('checks key existence', () async {
    await storage.setString(
      'name',
      'Pranav',
    );

    expect(
      await storage.containsKey('name'),
      isTrue,
    );

    expect(
      await storage.containsKey('unknown'),
      isFalse,
    );
  });

  test('removes value', () async {
    await storage.setString(
      'name',
      'Pranav',
    );

    await storage.remove('name');

    expect(
      await storage.getString('name'),
      isNull,
    );
  });

  test('clears storage', () async {
    await storage.setString(
      'name',
      'Pranav',
    );

    await storage.setInt(
      'age',
      25,
    );

    await storage.clear();

    expect(
      await storage.containsKey('name'),
      isFalse,
    );

    expect(
      await storage.containsKey('age'),
      isFalse,
    );
  });
}