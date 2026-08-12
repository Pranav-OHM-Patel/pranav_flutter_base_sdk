import 'auth_credentials.dart';

enum AuthStatus {
  unknown,
  authenticated,
  unauthenticated,
}

class AuthState {
  final AuthStatus status;
  final AuthCredentials? credentials;

  const AuthState({
    required this.status,
    this.credentials,
  });

  bool get isAuthenticated => status == AuthStatus.authenticated;

  bool get isUnauthenticated => status == AuthStatus.unauthenticated;
}
