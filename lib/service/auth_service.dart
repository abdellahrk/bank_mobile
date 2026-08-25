import 'package:bank/enum/auth_status.dart';
import 'package:bank/main.dart';
import 'package:bank/service/api_service.dart';
import 'package:bank/service/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:signals/signals_flutter.dart';

class AuthService {
  get apiService => getIt<ApiService>();
  final loading = signal(false);
  TokenStorage get tokenStorage => getIt<TokenStorage>();
  final authState = signal(AuthStatus.unknown);

  Future<Response> login(String username, String password) async {
    loading.value = true;
    try {
      final response = await apiService.login(username, password);
      if (response.statusCode == 200) {
        final accessToken = response.data['token'];
        final refreshToken = response.data['refresh_token'];
        await tokenStorage.saveToken(accessToken);
        await tokenStorage.saveRefreshToken(refreshToken);
        authState.value = AuthStatus.authenticated;
      }
      return response;
    } finally {
      loading.value = false;
    }
  }

  Future<void> logout() async {
    loading.value = true;
    try {
      // await apiService.logout();
      await tokenStorage.deleteRefreshToken();
      await tokenStorage.deleteToken();
      authState.value = AuthStatus.unauthenticated;
    } finally {
      loading.value = false;
    }
  }

  Future<void> updatePassword(String password, String confirmPassword) async {
    loading.value = true;
    try {
      await apiService.updatePassword(password, confirmPassword);
    } finally {
      loading.value = false;
    }
  }
}
