import 'package:bank/main.dart';
import 'package:bank/service/auth_service.dart';
import 'package:bank/service/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';

class LoginUi extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginUi> createState() => _LoginUiState();
}

class _LoginUiState extends State<LoginUi> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final _showPassword = signal<bool>(false);
  final submitting = signal(false);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _loadData();
    super.initState();
  }

  Future<void> _loadData() async {
    final token = await getIt<TokenStorage>().getToken();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              Text(
                "Sign In",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: .all(.circular(20))),
                  hintText: "Email",
                ),
              ),
              SizedBox(height: 20),
              SignalBuilder(
                builder: (context) {
                  return TextField(
                    controller: passwordController,
                    obscuringCharacter: "*",
                    obscureText: !_showPassword.value,
                    keyboardType: TextInputType.visiblePassword,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: .all(.circular(20)),
                      ),
                      hintText: "Password",
                      suffixIcon: IconButton(
                        onPressed: () {
                          _showPassword.value = !_showPassword.value;
                        },
                        icon: _showPassword.value
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () => context.pushNamed("forgot_password"),
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SignalBuilder(
                builder: (context) {
                  return SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: submitting.value
                          ? null
                          : () {
                              _login();
                            },
                      style: ButtonStyle(),
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: Divider(thickness: 0.5)),
                  SizedBox(width: 5),

                  Text("Don't have an account?"),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: () => context.goNamed("signup"),
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _login() async {
    submitting.value = true;
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Please fill in all fields")));
      return;
    }

    final email = emailController.text;
    final password = passwordController.text;

    final authService = getIt<AuthService>();
    try {
      final response = await authService.login(email, password);
      if (response.statusCode == 200) {
        if (!mounted) return;
        context.goNamed("bottom_navigation");
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Invalid credentials")));
        return;
      }
    } finally {
      submitting.value = false;
    }
  }
}
