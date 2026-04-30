
import 'package:flutter/material.dart';
import 'auth/login.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth/signup.dart';
import 'auth/otp_screen.dart';

void main() {
  runApp(const ProviderScope(child : MyApp()),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VibeSync',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/otp': (context) => const OtpScreen(),
      },
      home: const LoginScreen(),
    );
  }
}


