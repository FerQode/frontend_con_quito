import 'package:flutter_test/flutter_test.dart';
import 'package:con_quito_app/core/network/api_client.dart';

void main() {
  group('ApiClient Tests (TDD)', () {
    late ApiClient apiClient;

    setUp(() {
      apiClient = ApiClient(baseUrl: 'http://localhost:8000');
    });

    test('ApiClient initializes with correct base URL and default options', () {
      expect(apiClient.dio.options.baseUrl, 'http://localhost:8000');
      expect(apiClient.dio.options.connectTimeout, const Duration(seconds: 15));
      expect(apiClient.dio.options.receiveTimeout, const Duration(seconds: 15));
    });

    test('ApiClient includes JSON content-type header', () {
      expect(apiClient.dio.options.headers['Content-Type'], 'application/json');
    });
  });
}
