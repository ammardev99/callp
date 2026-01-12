import 'package:callp/controllers/login_controller.dart';
import 'package:callp/widgets/input_field.dart';
import 'package:callp/view/auth/signup.dart';
import 'package:callp/widgets/button.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final LoginController loginController = LoginController();

  @override
  void dispose() {
    loginController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: loginController.loginFormKey,
          child: Column(
            children: [
              MyTextField(
                controller: loginController.emailController,
                label: 'Email',
                hint: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              MyTextField(
                controller: loginController.passwordController,
                label: 'Password',
                hint: 'Enter your password',
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  if (value.length < 6) {
                    return 'Minimum 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              AsyncButton(
                text: 'Login',
                onPressed: () async {
                  await loginController.submitLogin(context);
                },
              ),
              const SizedBox(height: 16),
              AsyncButton(
                text: "Don't have an account? Signup",
                outlined: true,
                onPressed: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignUp()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
