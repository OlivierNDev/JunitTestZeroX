import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/user_model.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient();
  
  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.register,
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );
      
      if (response.statusCode == 200 && response.data['success'] == true) {
        final token = response.data['token'];
        if (token != null) {
          await _apiClient.setAuthTokens(token, '');
        }
        return {
          'success': true,
          'message': response.data['message'] ?? 'Registration successful. Please verify your email.',
          'token': token,
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Registration failed',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Error: ${e.toString()}',
      };
    }
  }
  
  Future<Map<String, dynamic>> verifyEmail(String email, String otp) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.verifyEmail,
        data: {
          'email': email,
          'otp': otp,
        },
      );
      
      if (response.statusCode == 200 && response.data['success'] == true) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Email verified successfully',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Verification failed',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Error: ${e.toString()}',
      };
    }
  }
  
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );
      
      if (response.statusCode == 200 && response.data['success'] == true) {
        final data = response.data['data'];
        final accessToken = data['accesstoken'];
        final refreshToken = data['refreshToken'];
        
        if (accessToken != null) {
          await _apiClient.setAuthTokens(accessToken, refreshToken ?? '');
        }
        
        return {
          'success': true,
          'message': response.data['message'] ?? 'Login successful',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Login failed',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Error: ${e.toString()}',
      };
    }
  }
  
  Future<UserModel?> getUserDetails() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.userDetails);
      if (response.statusCode == 200 && response.data['success'] == true) {
        return UserModel.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  
  Future<void> logout() async {
    try {
      await _apiClient.get(ApiEndpoints.logout);
    } catch (e) {
      // Continue even if logout fails
    } finally {
      await _apiClient.clearAuthTokens();
    }
  }
  
  Future<bool> checkHealth() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.health);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
  
  Future<bool> isAuthenticated() async {
    final token = await _apiClient.getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
