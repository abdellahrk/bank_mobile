import 'package:bank/service/token_storage.dart';
import 'package:bank/ui/auth/interceptor/auth_interceptor.dart';
import 'package:dio/dio.dart';

class ApiService {
  final apiUrl = "https://lala-superaerial-jannet.ngrok-free.dev/api";

  ApiService() {
    configureClient();
  }

  final client = Dio();

  void configureClient() {
    final clientOptions = BaseOptions(
      baseUrl: apiUrl,
      contentType: 'application/json',
    );

    client.options = clientOptions;
    client.interceptors.add(
      AuthInterceptor(client: client, tokenStorage: TokenStorage()),
    );
  }

  Future<dynamic> healthCheck() async {
    final response = await client.get('/health');
    print(response.data);
    return response.data;
  }

  Future<Response> login(String email, String password) async {
    return await client.post(
      '$apiUrl/login',
      data: {'email': email, 'password': password},
    );
  }

  Future<Response> getProfile() async {
    return await client.get('$apiUrl/profile');
  }
}
