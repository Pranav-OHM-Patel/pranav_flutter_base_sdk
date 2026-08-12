import 'package:sdk_auth/sdk_auth.dart';
import 'package:sdk_storage/sdk_storage.dart';

class StorageAuthSessionStore implements AuthSessionStore {
  final KeyValueStorage _storage;

  const StorageAuthSessionStore(this._storage);

  static const String _accessTokenKey = 'auth.access_token';
  static const String _refreshTokenKey = 'auth.refresh_token';

  @override
  Future<AuthCredentials?> read() async {
    final accessToken = await _storage.getString(_accessTokenKey);
    final refreshToken = await _storage.getString(_refreshTokenKey);

    if (accessToken == null && refreshToken == null) {
      return null;
    }

    return AuthCredentials(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  @override
  Future<void> write(AuthCredentials credentials) async {
    if (credentials.accessToken != null) {
      await _storage.setString(
        _accessTokenKey,
        credentials.accessToken!,
      );
    } else {
      await _storage.remove(_accessTokenKey);
    }

    if (credentials.refreshToken != null) {
      await _storage.setString(
        _refreshTokenKey,
        credentials.refreshToken!,
      );
    } else {
      await _storage.remove(_refreshTokenKey);
    }
  }

  @override
  Future<void> clear() async {
    await _storage.remove(_accessTokenKey);
    await _storage.remove(_refreshTokenKey);
  }
}