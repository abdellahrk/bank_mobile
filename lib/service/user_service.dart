import 'dart:convert';

import 'package:bank/enum/auth_status.dart';
import 'package:bank/main.dart';
import 'package:bank/model/transaction_model.dart';
import 'package:bank/model/user_profile.dart';
import 'package:bank/service/api_service.dart';
import 'package:bank/service/auth_service.dart';
import 'package:bank/service/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:signals/signals_core.dart';

class UserService {
  ApiService get apiService => getIt<ApiService>();
  AuthService get authService => getIt<AuthService>();
  TokenStorage get tokenStorage => getIt<TokenStorage>();
  final loading = signal(false);
  final profile = signal<UserProfile?>(null);
  final transactions = signal<List<TransactionModel>>([]);

  Future<void> getProfile() async {
    try {
      final response = await apiService.getProfile();
      profile.value = UserProfile.fromJson(response.data);
      authService.authState.value = AuthStatus.authenticated;
      print(response.data);
      print(await tokenStorage.getRefreshToken());
    } on DioException catch (e) {
      print(await tokenStorage.getRefreshToken());
      print(e.response?.data);
    } finally {
      loading.value = false;
    }
  }

  Future<void> getTransactions() async {
    loading.value = true;
    try {
      final response = await apiService.getTransactions();
      print(response.data);
      transactions.value = jsonDecode(response.data)
          .map((e) => TransactionModel.fromJson(e))
          .toList();
      print(response.data);
    } on DioException catch (e) {
      if (kDebugMode) {
        print(e.response?.data);
      }
    } finally {
      loading.value = false;
    }
  }
}
