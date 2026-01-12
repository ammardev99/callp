// ignore_for_file: use_build_context_synchronously

import 'package:callp/core/services/auth_service.dart';
import 'package:callp/view/home.dart';
import 'package:flutter/material.dart';

class LoginController {
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthService _authService = AuthService();

  bool isLoading = false;

  Future<void> submitLogin(BuildContext context) async {
    if (!loginFormKey.currentState!.validate()) {
      return;
    }

    isLoading = true;

    try {
      await _authService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      debugPrint('LOGIN SUCCESS');

      // Navigate to dashboard/home
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Home()));
    } catch (e) {
      debugPrint('LOGIN ERROR => $e');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Login failed')));
    } finally {
      isLoading = false;
    }
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
