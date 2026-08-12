import 'environment.dart';

class SdkConfig {
  final Environment environment;
  final String apiBaseUrl;

  const SdkConfig({
    required this.environment,
    required this.apiBaseUrl,
  });

  bool get isProduction => environment.isProduction;

  bool get isDevelopment => environment.isDevelopment;

  bool get isStaging => environment.isStaging;
}