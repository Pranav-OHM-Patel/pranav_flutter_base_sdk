import 'package:sdk_network/sdk_network.dart';
import 'package:test/test.dart';

void main() {
  test('ApiClient supports all HTTP methods', () {
    final client = ApiClient(
      baseUrl: 'https://example.com',
    );

    expect(client.get<String>, isA<Function>());
    expect(client.post<String>, isA<Function>());
    expect(client.put<String>, isA<Function>());
    expect(client.patch<String>, isA<Function>());
    expect(client.delete<String>, isA<Function>());
  });
}