import 'package:flutter_test/flutter_test.dart';
import 'package:con_quito_app/features/auth/domain/models/login_request.dart';
import 'package:con_quito_app/features/auth/domain/models/auth_response.dart';

void main() {
  group('Auth SDD Models Tests (TDD)', () {
    test('LoginRequest serializes to OpenAPI JSON payload', () {
      final request = LoginRequest(username: 'admin_quito', password: 'SecretPassword123');

      final json = request.toJson();

      expect(json['username'], 'admin_quito');
      expect(json['password'], 'SecretPassword123');
    });

    test('AuthResponse deserializes JWT tokens from backend API', () {
      final json = {
        'access': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.sample_access',
        'refresh': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.sample_refresh',
      };

      final response = AuthResponse.fromJson(json);

      expect(response.accessToken, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.sample_access');
      expect(response.refreshToken, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.sample_refresh');
    });
  });
}
