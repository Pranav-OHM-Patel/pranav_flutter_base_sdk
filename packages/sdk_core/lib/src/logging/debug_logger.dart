import 'sdk_logger.dart';

class DebugLogger implements SdkLogger {
  const DebugLogger();

  @override
  void debug(String message) {
    print('[DEBUG] $message');
  }

  @override
  void info(String message) {
    print('[INFO] $message');
  }

  @override
  void warning(String message) {
    print('[WARNING] $message');
  }

  @override
  void error(
      String message, {
        Object? error,
        StackTrace? stackTrace,
      }) {
    print('[ERROR] $message');

    if (error != null) {
      print('Error: $error');
    }

    if (stackTrace != null) {
      print(stackTrace);
    }
  }
}