import 'package:bank/service/api_service.dart';
import 'package:bank/service/app_router.dart';
import 'package:bank/service/auth_service.dart';
import 'package:bank/service/token_storage.dart';
import 'package:bank/service/user_service.dart';
import 'package:bank/util/colors.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  addDependencies();
  runApp(const MyApp());
}

final getIt = GetIt.instance;
final navigatorKey = GlobalKey<NavigatorState>();

void addDependencies() {
  getIt.registerSingleton<ApiService>(ApiService());
  getIt.registerSingleton<AuthService>(AuthService());
  getIt.registerSingleton<TokenStorage>(TokenStorage());
  getIt.registerSingleton<UserService>(UserService());
  addAsyncDependencies();
}

Future<void> addAsyncDependencies() async {
  await Future.wait([
    getIt<UserService>().getProfile(),
    getIt<ApiService>().healthCheck(),
  ]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: pureYellow),
        useMaterial3: true,
        cardTheme: CardThemeData(
          color: appbgcolor,
          elevation: 2.0,
          margin: EdgeInsets.all(5),
        ),
        textTheme: TextTheme(bodyLarge: TextStyle(color: black)),
        filledButtonTheme: FilledButtonThemeData(
          style: ButtonStyle(backgroundColor: .all(colorPrimaryDark)),
        ),
      ),
    );
  }
}
