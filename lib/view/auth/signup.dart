import 'package:callp/controllers/signup_controller.dart';
import 'package:callp/widgets/input_field.dart';
import 'package:callp/widgets/button.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final RegisterController registerController = RegisterController();

  @override
  void dispose() {
    registerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: registerController.registerFormKey,
          child: Column(
            children: [
              MyTextField(
                controller: registerController.nameController,
                label: 'Full Name',
                hint: 'Enter your name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Name is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              MyTextField(
                controller: registerController.emailController,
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
                controller: registerController.passwordController,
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
                text: 'Sign Up',
                onPressed: () async {
                  await registerController.submitRegister(context);
                },
              ),
              const SizedBox(height: 16),
              AsyncButton(
                text: 'Already have an account? Log In',
                outlined: true,
                onPressed: () async {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
