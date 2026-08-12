class AuthCredentials {
  final String? accessToken;
  final String? refreshToken;

  const AuthCredentials({
    this.accessToken,
    this.refreshToken,
  });

  bool get hasAccessToken => accessToken != null;

  bool get hasRefreshToken => refreshToken != null;
}
