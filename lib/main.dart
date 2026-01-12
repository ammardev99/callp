import 'package:flutter/material.dart';
import 'package:callp/view/auth/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // must be async-safe
  debugPrint('Binding initialized');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Login(),
    );
  }
}
