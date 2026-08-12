class ApiResponse<T> {
  final T data;
  final int? statusCode;
  final Map<String, List<String>> headers;

  const ApiResponse({
    required this.data,
    this.statusCode,
    this.headers = const {},
  });

  bool get isSuccessful {
    final code = statusCode;

    if (code == null) {
      return false;
    }

    return code >= 200 && code < 300;
  }
}