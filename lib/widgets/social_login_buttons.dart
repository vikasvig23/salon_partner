import 'package:flutter/material.dart';

class SocialLoginButtons extends StatelessWidget {
  final void Function()? onGoogle;
  final void Function()? onFacebook;
  const SocialLoginButtons({super.key, this.onGoogle, this.onFacebook});

  @override
  Widget build(BuildContext context) {
    return Column( 
      children: [
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          icon: Image.asset('assets/google.png', height: 24),
          label: const Text('Continue with Google'),
          onPressed: onGoogle,
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1877F3),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          icon: Image.asset('assets/fb.jpg', height: 24),
          label: const Text('Continue with Facebook'),
          onPressed: onFacebook,
        ),
      ],
    );
  }
}
