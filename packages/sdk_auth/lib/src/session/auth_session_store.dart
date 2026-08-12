import '../models/auth_credentials.dart';

abstract interface class AuthSessionStore {
  Future<AuthCredentials?> read();

  Future<void> write(AuthCredentials credentials);

  Future<void> clear();
}