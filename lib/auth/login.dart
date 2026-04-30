import 'package:flutter/material.dart';
import 'dart:math';
import '../home_page.dart';
import '../theme/dracula_theme.dart';
import 'regis.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  String countryCode = '+91';
  bool isOtpView = false;

  // OTP controllers and focus nodes
  final List<TextEditingController> otpControllers =
  List.generate(6, (_) => TextEditingController());
  final List<FocusNode> otpFocusNodes = List.generate(6, (_) => FocusNode());

  // Back button handling
  Future<bool> _onWillPop() async {
    if (isOtpView) {
      setState(() => isOtpView = false);
      return false; // don’t exit
    }
    return true; // exit app
  }

  @override
  void dispose() {
    phoneController.dispose();
    for (var c in otpControllers) {
      c.dispose();
    }
    for (var f in otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: draculaTheme,
      child: WillPopScope(
        onWillPop: _onWillPop,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: Column(
              children: [
                // Non-scrollable content: responsive banner + content area
                // Banner height is responsive so the layout fits on most screens
                // Make the whole top section take available space so inner Expanded
                // in the LayoutBuilder has bounded constraints.
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final screenHeight = MediaQuery.of(context).size.height;
                      // Slightly smaller banner so the form comfortably fits on most phones
                      final bannerHeight = min(360.0, screenHeight * 0.38);
                      return Column(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(30),
                            ),
                            child: SizedBox(
                              height: bannerHeight,
                              width: double.infinity,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    "assets/salon_banner.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color.fromARGB(191, 0, 0, 0), // 0.75 opacity
                                          Colors.transparent,
                                        ],
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                      ),
                                    ),
                                  ),
                                  const Positioned(
                                    bottom: 30,
                                    left: 20,
                                    child: Text(
                                      "Look Good,\nFeel Confident ✂️",
                                      style: TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Content area uses remaining space and is not scrollable
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: isOtpView ? _buildOtpView() : _buildLoginView(),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // Fixed bottom area: Register button (always visible)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF8BE9FD), Color(0xFF5EE0C7)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Color.fromARGB(38, 0, 0, 0), // subtle shadow
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SalonRegistrationScreen()),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.storefront_outlined, color: Colors.white),
                            SizedBox(width: 10),
                            Text(
                              'Register your salon',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 LOGIN VIEW
  Widget _buildLoginView() {
    return Column(
      key: const ValueKey("login"),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        const Text(
          "Welcome 👋",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text.rich(
          TextSpan(
            text: "Enter your ",
            style: TextStyle(color: Colors.grey),
            children: [
              TextSpan(
                text: "phone number",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
              TextSpan(text: " to continue"),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: countryCode,
                dropdownColor: const Color(0xFF44475A),
                style: const TextStyle(color: Color(0xFFBD93F9), fontWeight: FontWeight.bold),
                items: const [
                  DropdownMenuItem(value: '+91', child: Text('+91')),
                  DropdownMenuItem(value: '+1', child: Text('+1')),
                  DropdownMenuItem(value: '+44', child: Text('+44')),
                ],
                onChanged: (val) => setState(() => countryCode = val!),
              ),
            ),
            const SizedBox(width: 10),
            Container(height: 24, width: 1, color: Color.fromARGB(102, 158, 158, 158)), // 0.4 opacity of grey
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                decoration: const InputDecoration(
                  hintText: "98765 43210",
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(height: 1, color: Color.fromARGB(77, 158, 158, 158)), // 0.3 opacity
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () {
              if (phoneController.text.length >= 10) {
                // Clear previous OTP
                for (var c in otpControllers) {
                  c.clear();
                }
                setState(() => isOtpView = true);
              }
            },
            child: const Text("Continue"),
          ),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            "We’ll send you a verification code",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),
        const SizedBox(height: 18),
        const SizedBox.shrink(),
      ],
    );
  }

  // 🔹 OTP VIEW
  Widget _buildOtpView() {
    return Column(
      key: const ValueKey('otp'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        const Text('Verify OTP 🔐', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text.rich(
          TextSpan(
            text: 'Code sent to ',
            style: const TextStyle(color: Colors.grey),
            children: [
              TextSpan(
                text: '$countryCode ${phoneController.text}',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (index) => SizedBox(
            width: 45,
            height: 55,
            child: TextField(
              controller: otpControllers[index],
              focusNode: otpFocusNodes[index],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              style: const TextStyle(fontSize: 20),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: const Color(0xFF44475A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                if (value.isNotEmpty) {
                  if (index < 5) {
                    FocusScope.of(context).requestFocus(otpFocusNodes[index + 1]);
                  } else {
                    FocusScope.of(context).unfocus();
                  }
                } else {
                  if (index > 0) {
                    FocusScope.of(context).requestFocus(otpFocusNodes[index - 1]);
                  }
                }
              },
            ),
          )),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () {
              final otp = otpControllers.map((c) => c.text).join();
              if (otp.length == 6) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                  (Route<dynamic> route) => false,
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter valid 6-digit OTP')),
                );
              }
            },
            child: const Text('Verify & Continue'),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: TextButton(
            onPressed: () => setState(() => isOtpView = false),
            child: const Text('Edit phone number'),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}