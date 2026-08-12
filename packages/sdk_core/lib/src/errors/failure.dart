import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.network({
    String? message,
  }) = NetworkFailure;

  const factory Failure.server({
    String? message,
    int? statusCode,
  }) = ServerFailure;

  const factory Failure.validation({
    String? message,
    Map<String, String>? fields,
  }) = ValidationFailure;

  const factory Failure.unauthorized({
    String? message,
  }) = UnauthorizedFailure;

  const factory Failure.unknown({
    String? message,
  }) = UnknownFailure;
}