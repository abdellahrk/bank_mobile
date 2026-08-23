import 'package:bank/enum/auth_status.dart';
import 'package:bank/main.dart';
import 'package:bank/model/user_profile.dart';
import 'package:bank/service/api_service.dart';
import 'package:bank/service/auth_service.dart';
import 'package:signals/signals_core.dart';

class UserService {
  ApiService get apiService => getIt<ApiService>();
  AuthService get authService => getIt<AuthService>();
  final loading = signal(false);
  final profile = signal<UserProfile?>(null);
  Future<void> getProfile() async {
    try {
      final response = await apiService.getProfile();
      profile.value = UserProfile.fromJson(response.data);
      authService.authState.value = AuthStatus.authenticated;
      print(response.data);
    } finally {
      loading.value = false;
    }
  }
}
