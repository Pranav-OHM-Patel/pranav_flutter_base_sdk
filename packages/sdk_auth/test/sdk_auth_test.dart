import 'package:sdk_auth/sdk_auth.dart';
import 'package:test/test.dart';

void main() {
  test('AuthCredentials exposes token presence helpers', () {
    const credentials = AuthCredentials(
      accessToken: 'access-token',
      refreshToken: 'refresh-token',
    );

    expect(credentials.hasAccessToken, isTrue);
    expect(credentials.hasRefreshToken, isTrue);
  });

  test('AuthCredentials handles missing tokens', () {
    const credentials = AuthCredentials();

    expect(credentials.hasAccessToken, isFalse);
    expect(credentials.hasRefreshToken, isFalse);
  });

  test('AuthState exposes authentication status helpers', () {
    const authenticatedState = AuthState(
      status: AuthStatus.authenticated,
      credentials: AuthCredentials(accessToken: 'access-token'),
    );

    const unauthenticatedState = AuthState(
      status: AuthStatus.unauthenticated,
    );

    expect(authenticatedState.isAuthenticated, isTrue);
    expect(authenticatedState.isUnauthenticated, isFalse);
    expect(unauthenticatedState.isAuthenticated, isFalse);
    expect(unauthenticatedState.isUnauthenticated, isTrue);
  });
}
