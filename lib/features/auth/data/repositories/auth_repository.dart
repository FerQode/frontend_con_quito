import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/models/login_request.dart';
import '../../domain/models/auth_response.dart';

class AuthRepository {
  final ApiClient apiClient;

  AuthRepository({required this.apiClient});

  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await apiClient.dio.post(
        '/api/v1/token/',
        data: request.toJson(),
      );

      return AuthResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(e.response?.data['detail'] ?? 'Error de autenticación en el servidor');
    }
  }

  Future<String> refreshToken(String refreshToken) async {
    try {
      final response = await apiClient.dio.post(
        '/api/v1/token/refresh/',
        data: {'refresh': refreshToken},
      );

      return response.data['access'] as String;
    } on DioException catch (e) {
      throw Exception(e.response?.data['detail'] ?? 'Sesión expirada. Por favor inicie sesión nuevamente');
    }
  }
}
