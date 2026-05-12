
import 'package:flutter/material.dart';
import 'auth/phone_login/login.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth/signup.dart';
import 'auth/otpVerify/otp_screen.dart';

void main() {
  runApp(const ProviderScope(child : MyApp()),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'salon partner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const Login(),
        '/signup': (context) => const SignupScreen(),
        '/otp': (context) => const OtpScreen(),
      },
      home: const Login(),
    );
  }
}


