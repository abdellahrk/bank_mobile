import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:bank/main.dart';
import 'package:bank/service/user_service.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashUi extends StatefulWidget {
  const SplashUi({super.key});

  @override
  State<SplashUi> createState() => _SplashUiState();
}

class _SplashUiState extends State<SplashUi>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _loadData();
    super.initState();

    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    await getIt<UserService>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlutterSplashScreen.fadeIn(
        useImmersiveMode: true,
        childWidget: SizedBox(
          height: 200,
          width: 200,
          child: Image.asset("assets/dart_bird.png"),
        ),
        asyncNavigationCallback: () async {
          await Future.delayed(const Duration(seconds: 2));
          if (context.mounted) {
            context.goNamed('bottom_navigation');
          }
        },
      ),
    );
  }
}
