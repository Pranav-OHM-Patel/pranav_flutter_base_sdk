import 'package:dio/dio.dart';
import 'package:sdk_core/sdk_core.dart';

class LoggingInterceptor extends Interceptor {
  final SdkLogger logger;

  LoggingInterceptor(this.logger);

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {
    logger.debug(
      'REQUEST: ${options.method} ${options.uri}',
    );

    handler.next(options);
  }

  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) {
    logger.debug(
      'RESPONSE: ${response.statusCode} ${response.requestOptions.uri}',
    );

    handler.next(response);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {
    logger.error(
      'NETWORK ERROR: ${err.requestOptions.uri}',
      error: err,
      stackTrace: err.stackTrace,
    );

    handler.next(err);
  }
}