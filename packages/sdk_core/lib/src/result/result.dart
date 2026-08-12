import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sdk_core/src/errors/failure.dart';

part 'result.freezed.dart';

@freezed
sealed class Result<T> with _$Result<T> {
  const factory Result.success(T data) = Success<T>;

  const factory Result.failure(Failure failure) = FailureResult<T>;
}

extension ResultExtensions<T> on Result<T> {
  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is FailureResult<T>;
}