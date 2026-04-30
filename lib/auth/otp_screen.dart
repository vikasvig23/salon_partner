import 'package:flutter/material.dart';
import '../widgets/pin_code_field.dart';
import '../theme/dracula_theme.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController otpController = TextEditingController();
    return Theme(
      data: draculaTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('OTP Verification')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Enter the OTP sent to your phone'),
              const SizedBox(height: 24),
              Center(
                child: PinCodeField(
                  length: 4,
                  controller: otpController,
                  onChanged: (value) {},
                  themeColor: const Color(0xFF44475A),
                  borderColor: const Color(0xFF6272A4),
                  focusedColor: const Color(0xFFBD93F9),
                  textColor: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // TODO
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('OTP resent!')),
                  );
                },
                child: const Text('Resend OTP', style: TextStyle(color: Color(0xFFBD93F9))),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  
                  if (otpController.text.length == 4) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('OTP Verified!')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter 4 digit OTP')),
                    );
                  }
                },
                child: const Text('Verify'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
