// ignore_for_file: use_build_context_synchronously

import 'package:callp/core/services/auth_service.dart';
import 'package:callp/view/home.dart';
import 'package:flutter/material.dart';

class RegisterController {
  final GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthService _authService = AuthService();

  bool isLoading = false;

  Future<void> submitRegister(BuildContext context) async {
    if (!registerFormKey.currentState!.validate()) {
      return;
    }

    isLoading = true;

    try {
      await _authService.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      debugPrint('REGISTER SUCCESS');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully')),
      );
      // Redirect to login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Home()),
      );
    } catch (e) {
      debugPrint('REGISTER ERROR => $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration failed')));
    } finally {
      isLoading = false;
    }
  }

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}


// declearation
// defination
// invocke
// dispose