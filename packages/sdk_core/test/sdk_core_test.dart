import 'package:sdk_core/sdk_core.dart';
import 'package:test/test.dart';

void main() {
  test('Result can represent success', () {
    const result = Result.success('Hello');

    expect(result, isA<Success<String>>());
  });

  test('Result can represent network failure', () {
    const result = Result<String>.failure(
      Failure.network(
        message: 'No internet connection',
      ),
    );

    expect(result, isA<FailureResult<String>>());
  });

  test('Failure can contain server status code', () {
    const failure = Failure.server(
      message: 'Internal server error',
      statusCode: 500,
    );

    expect(failure, isA<ServerFailure>());
  });
}