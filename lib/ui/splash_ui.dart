import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashUi extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashUi> createState() => _SplashUiState();
}

class _SplashUiState extends State<SplashUi>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
          await Future.delayed(const Duration(seconds: 3));
          if (context.mounted) {
            context.goNamed('bottom_navigation');
          }
        },
      ),
    );
  }
}
