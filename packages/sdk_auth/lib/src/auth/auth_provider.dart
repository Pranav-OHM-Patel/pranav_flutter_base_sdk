import '../models/auth_credentials.dart';
import '../models/auth_state.dart';

abstract interface class AuthProvider {
  Future<AuthState> getCurrentState();

  Future<AuthCredentials> signIn({
    required Map<String, dynamic> credentials,
  });

  Future<void> signOut();

  Future<AuthCredentials?> refreshCredentials();
}
