class ApiRequestOptions {
  final Map<String, dynamic>? headers;
  final Map<String, dynamic>? queryParameters;

  const ApiRequestOptions({
    this.headers,
    this.queryParameters,
  });
}