import 'package:bank/service/token_storage.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  final Dio client;
  final TokenStorage tokenStorage;

  Future<String?>? _refreshingToken;

  AuthInterceptor({required this.client, required this.tokenStorage});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await tokenStorage.getToken();

    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    print("Test interceptor response");
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    if (_isAuthEndpoint(err.requestOptions)) {
      return handler.next(err);
    }

    try {
      _refreshingToken ??= _refreshAccessToken();

      final newAccessToken = await _refreshingToken;
      _refreshingToken = null;

      if (newAccessToken == null) {
        await tokenStorage.clear();
        return handler.next(err);
      }

      final requestOptions = err.requestOptions;

      requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';

      final response = await client.fetch(requestOptions);

      return handler.resolve(response);
    } catch (e) {
      _refreshingToken = null;
      await tokenStorage.clear();

      return handler.next(err);
    }
  }

  Future<String?> _refreshAccessToken() async {
    final refreshToken = await tokenStorage.getRefreshToken();

    if (refreshToken == null) {
      return null;
    }

    final response = await client.post(
      '/token/refresh',
      data: {'refreshToken': refreshToken},
      options: Options(headers: {'Authorization': null}),
    );

    final newAccessToken = response.data['accessToken'];
    final newRefreshToken = response.data['refreshToken'];

    await tokenStorage.saveToken(newAccessToken);

    if (newRefreshToken != null) {
      await tokenStorage.saveRefreshToken(newRefreshToken);
    }

    return newAccessToken;
  }
}

bool _isAuthEndpoint(RequestOptions options) {
  final path = options.uri.path;

  return path == '/api/login' ||
      path == '/api/register' ||
      path == '/api/forgot-password' ||
      path == '/api/token/refresh';
}
