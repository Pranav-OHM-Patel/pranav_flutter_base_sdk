abstract interface class AuthTokenProvider {
  Future<String?> getAccessToken();
}