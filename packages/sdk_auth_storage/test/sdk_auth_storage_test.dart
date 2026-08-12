import 'package:sdk_auth/sdk_auth.dart';
import 'package:sdk_auth_storage/sdk_auth_storage.dart';
import 'package:sdk_storage/sdk_storage.dart';
import 'package:test/test.dart';

void main() {
  late KeyValueStorage storage;
  late AuthSessionStore sessionStore;

  setUp(() {
    storage = MemoryStorage();
    sessionStore = StorageAuthSessionStore(storage);
  });

  group('StorageAuthSessionStore', () {
    test('returns null when no credentials are stored', () async {
      final result = await sessionStore.read();

      expect(result, isNull);
    });

    test('stores and reads access token', () async {
      const credentials = AuthCredentials(
        accessToken: 'access-token',
      );

      await sessionStore.write(credentials);

      final result = await sessionStore.read();

      expect(result, isNotNull);
      expect(result!.accessToken, 'access-token');
      expect(result.refreshToken, isNull);
    });

    test('stores and reads refresh token', () async {
      const credentials = AuthCredentials(
        refreshToken: 'refresh-token',
      );

      await sessionStore.write(credentials);

      final result = await sessionStore.read();

      expect(result, isNotNull);
      expect(result!.accessToken, isNull);
      expect(result.refreshToken, 'refresh-token');
    });

    test('stores and reads both tokens', () async {
      const credentials = AuthCredentials(
        accessToken: 'access-token',
        refreshToken: 'refresh-token',
      );

      await sessionStore.write(credentials);

      final result = await sessionStore.read();

      expect(result, isNotNull);
      expect(result!.accessToken, 'access-token');
      expect(result.refreshToken, 'refresh-token');
    });

    test('clear removes stored credentials', () async {
      const credentials = AuthCredentials(
        accessToken: 'access-token',
        refreshToken: 'refresh-token',
      );

      await sessionStore.write(credentials);

      await sessionStore.clear();

      final result = await sessionStore.read();

      expect(result, isNull);
    });

    test('writing new credentials replaces old credentials', () async {
      const firstCredentials = AuthCredentials(
        accessToken: 'old-access-token',
        refreshToken: 'old-refresh-token',
      );

      const secondCredentials = AuthCredentials(
        accessToken: 'new-access-token',
        refreshToken: 'new-refresh-token',
      );

      await sessionStore.write(firstCredentials);
      await sessionStore.write(secondCredentials);

      final result = await sessionStore.read();

      expect(result, isNotNull);
      expect(result!.accessToken, 'new-access-token');
      expect(result.refreshToken, 'new-refresh-token');
    });

    test('removes old refresh token when new credentials do not contain one',
            () async {
          const firstCredentials = AuthCredentials(
            accessToken: 'access-token',
            refreshToken: 'refresh-token',
          );

          const secondCredentials = AuthCredentials(
            accessToken: 'new-access-token',
          );

          await sessionStore.write(firstCredentials);
          await sessionStore.write(secondCredentials);

          final result = await sessionStore.read();

          expect(result, isNotNull);
          expect(result!.accessToken, 'new-access-token');
          expect(result.refreshToken, isNull);
        });

    test('removes old access token when new credentials do not contain one',
            () async {
          const firstCredentials = AuthCredentials(
            accessToken: 'access-token',
            refreshToken: 'refresh-token',
          );

          const secondCredentials = AuthCredentials(
            refreshToken: 'new-refresh-token',
          );

          await sessionStore.write(firstCredentials);
          await sessionStore.write(secondCredentials);

          final result = await sessionStore.read();

          expect(result, isNotNull);
          expect(result!.accessToken, isNull);
          expect(result.refreshToken, 'new-refresh-token');
        });
  });
}