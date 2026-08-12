import 'package:dio/dio.dart';
import 'package:sdk_core/sdk_core.dart';

import '../../sdk_network.dart';
import '../interceptors/logging_interceptor.dart';

class ApiClient {
  final Dio _dio;
  final SdkLogger _logger;

  ApiClient({
    required String baseUrl,
    SdkLogger? logger,
  }) : _logger = logger ?? const DebugLogger(),
        _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 15),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ) {
    _dio.interceptors.add(
      LoggingInterceptor(_logger),
    );
  }

  Future<Result<ApiResponse<T>>> get<T>({
    required String path,
    T Function(dynamic data)? parser,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? requestOptions,
  }) {
    return _request<T>(
      method: 'GET',
      path: path,
      parser: parser,
      requestOptions: requestOptions,
    );
  }

  Future<Result<ApiResponse<T>>> post<T>({
    required String path,
    dynamic data,
    T Function(dynamic data)? parser,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? requestOptions,
  }) {
    return _request<T>(
      method: 'POST',
      path: path,
      data: data,
      parser: parser,
      requestOptions: requestOptions,
    );
  }

  Future<Result<ApiResponse<T>>> put<T>({
    required String path,
    dynamic data,
    T Function(dynamic data)? parser,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? requestOptions,
  }) {
    return _request<T>(
      method: 'PUT',
      path: path,
      data: data,
      parser: parser,
      requestOptions: requestOptions,
    );
  }

  Future<Result<ApiResponse<T>>> patch<T>({
    required String path,
    dynamic data,
    T Function(dynamic data)? parser,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? requestOptions,
  }) {
    return _request<T>(
      method: 'PATCH',
      path: path,
      data: data,
      parser: parser,
      requestOptions: requestOptions,
    );
  }

  Future<Result<ApiResponse<T>>> delete<T>({
    required String path,
    dynamic data,
    T Function(dynamic data)? parser,
    Map<String, dynamic>? queryParameters,
    ApiRequestOptions? requestOptions,
  }) {
    return _request<T>(
      method: 'DELETE',
      path: path,
      data: data,
      parser: parser,
      requestOptions: requestOptions,
    );
  }

  Future<Result<ApiResponse<T>>> _request<T>({
    required String method,
    required String path,
    dynamic data,
    T Function(dynamic data)? parser,
    ApiRequestOptions? requestOptions,
  }) async {
    try {
      final response = await _dio.request<dynamic>(
        path,
        data: data,
        queryParameters: requestOptions?.queryParameters,
        options: Options(
          method: method,
          headers: requestOptions?.headers,
        ),
      );

      final T resultData;

      if (parser != null) {
        resultData = parser(response.data);
      } else {
        resultData = response.data as T;
      }

      return Result.success(
        ApiResponse<T>(
          data: resultData,
          statusCode: response.statusCode,
          headers: response.headers.map,
        ),
      );
    } on DioException catch (error) {
      return Result.failure(
        _mapDioException(error),
      );
    } catch (error, stackTrace) {
      _logger.error(
        'Unexpected API error',
        error: error,
        stackTrace: stackTrace,
      );

      return Result.failure(
        Failure.unknown(
          message: error.toString(),
        ),
      );
    }
  }

  Failure _mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return Failure.network(
          message: error.message ?? 'Network connection failed',
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;

        if (statusCode == 401 || statusCode == 403) {
          return Failure.unauthorized(
            message: error.message ?? 'Unauthorized request',
          );
        }

        return Failure.server(
          message: error.message ?? 'Server returned an error',
          statusCode: statusCode,
        );

      case DioExceptionType.cancel:
        return Failure.unknown(
          message: 'Request was cancelled',
        );

      case DioExceptionType.badCertificate:
        return Failure.network(
          message: 'Invalid server certificate',
        );

      case DioExceptionType.unknown:
        return Failure.unknown(
          message: error.message ?? 'Unknown network error',
        );
    }
  }

  Dio get dio => _dio;
}