import 'package:flutter_test/flutter_test.dart';
import 'package:con_quito_app/core/network/api_client.dart';
import 'package:con_quito_app/features/auth/data/repositories/auth_repository.dart';

void main() {
  group('AuthRepository TDD Tests', () {
    late ApiClient apiClient;
    late AuthRepository authRepository;

    setUp(() {
      apiClient = ApiClient(baseUrl: 'http://localhost:8000');
      authRepository = AuthRepository(apiClient: apiClient);
    });

    test('AuthRepository instantiated with ApiClient', () {
      expect(authRepository.apiClient, equals(apiClient));
    });
  });
}
