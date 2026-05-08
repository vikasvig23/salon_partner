import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:nikait_customer/auth/otpVerify/otpVerifyVm.dart';
import 'package:nikait_customer/auth/partner_reg/onboarding1.dart';
import 'package:nikait_customer/auth/partner_reg/onboarding2.dart';
import 'package:nikait_customer/auth/partner_reg/partner_reg.dart';
import 'package:nikait_customer/auth/phone_login/loginVM.dart';
import 'package:nikait_customer/helper/pinCodeField.dart';
import 'package:nikait_customer/route/bottomNav.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';
import 'dart:math';
import '../../ui/home/home_page.dart';
import '../../theme/dracula_theme.dart';
import '../register/regis.dart';

class Login extends ConsumerStatefulWidget {
 final VoidCallback? onContinue;
 final bool useScaffold;
 

  const Login({
    super.key,
    this.onContinue,
    this.useScaffold = true,
  });

  @override
  ConsumerState<Login> createState() => _PhoneloginState();
}

class _PhoneloginState extends ConsumerState<Login>{

   final otpController = TextEditingController();

String phoneNumber = '';
String countryCode = '';
  String completePhoneNumber = '';

   final FocusNode phoneFocusNode = FocusNode();


  final TextEditingController phoneController = TextEditingController();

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

  phoneFocusNode.dispose();
  super.dispose();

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

      
  
    final TextEditingController otpController = TextEditingController();

     final state = ref.watch(loginViewModelProvider);
     final FocusNode phoneFocusNode = FocusNode();

         ref.listen<UiState>(loginViewModelProvider, (previous, next) {

  /// ONLY trigger when loading state changes
  if (previous?.isLoading != next.isLoading) {
    
    if (next.isLoading) {
      AppUtils.showLoader(context);
    } else {
      AppUtils.hideLoader(context);
    }
  }

  ///  HANDLE ERROR
  if (next.error != null && previous?.error != next.error) {
  //  AppUtils.showToast(context, next.error!);
  }
});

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
  child: SingleChildScrollView(
    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.5,
      ),
      child: IntrinsicHeight(
        child: isOtpView ? _buildOtpView() : _buildLoginView(),
      ),
    ),
  ),
),
                        ],
                      );
                    },
                  ),
                ),

                // Fixed bottom area: Register button (always visible)
              

                    
          
                      
                    
               
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 LOGIN VIEW
  Widget _buildLoginView() {
      final state = ref.watch(loginViewModelProvider);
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
        
          IntlPhoneField(
               focusNode: phoneFocusNode,
              initialCountryCode: 'IN',
              dropdownTextStyle: const TextStyle(color: Colors.black),
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                  counterText: "",
                hintText: 'Enter your phone number',
                hintStyle: const TextStyle(color: Colors.black, fontFamily: "MavenPro", fontWeight: FontWeight.w400),
                filled: true,
                fillColor: Color.fromARGB(102, 158, 158, 158),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
                onChanged: (phone) {
              phoneNumber = phone.number;          // only number
              countryCode = phone.countryCode;     // +91
            },
    
            ),
        
        const SizedBox(height: 8),
        Container(height: 1, color: Color.fromARGB(77, 158, 158, 158)), // 0.3 opacity
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed:  state.isLoading
                    ? null
                    : () {
          phoneFocusNode.unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        final vm = ref.read(loginViewModelProvider.notifier);
      
        vm.login(
          context: context,
          phone: phoneNumber,
          countryCode:countryCode,
          onSuccess: () {
           //  FocusScope.of(context).unfocus();
           for (var c in otpControllers) {
                  c.clear();
                }
                setState(() => isOtpView = true);
              
             widget.onContinue?.call();
  },
        );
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,  
              children: [
                const Center(
                    child: Text(
                 
                "Phone number not registered? ",
                style: TextStyle(color: Colors.white, fontSize: 12, fontFamily: "MavenPro", fontWeight: FontWeight.w400),
                textAlign: TextAlign.start,
              ),
                ),

               GestureDetector(
                       onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SalonRegistrationScreen()),
                          );
                       },
                      child: const Text(
                        "Register here.",
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                          fontFamily: "MavenPro",
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                
              ],
                
                  ),
      
   //     const SizedBox.shrink(),

         const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,  
              children: [
                const Center(
                    child: Text(
                 
                "Want to be Salon Partner? ",
                style: TextStyle(color: Colors.white, fontSize: 12, fontFamily: "MavenPro", fontWeight: FontWeight.w400),
                textAlign: TextAlign.start,
              ),
                ),

               GestureDetector(
                       onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const PartnerReg()),
                          );
                       },
                      child: const Text(
                        "Click here.",
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                          fontFamily: "MavenPro",
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                
              ],
                
                  ),
      ],
    );
  }

  // 🔹 OTP VIEW
  Widget _buildOtpView() {

    final state = ref.watch(otpVerifyVMProvider);
      final vm = ref.watch(loginViewModelProvider.notifier);

  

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
         PinCodeField(
          length: 6,
          controller: otpController,
          onChanged: (value) {},
          themeColor: Colors.grey,
         
          textColor: Colors.black,
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: state.isLoading
    ? null
    : () {
       
  final otp = otpController.text;

  ref.read(otpVerifyVMProvider.notifier).OtpVerify(
    context: context, 
    phone: vm.phone,
     countryCode: vm.countryCode,
      otp: otp, 
       onSuccess: () {
           //  FocusScope.of(context).unfocus();
            final otpVM = ref.read(otpVerifyVMProvider.notifier);
            final step = otpVM.otpResponse?.partner?.onboardingStep ?? 0;

           if (step == 1){
              widget.onContinue?.call();
                              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Onboarding1(),         
                ),
              );
           } 

            else if (step == 2) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Onboarding2()),
    );
       }
      else {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Bottomnav()),
    );
  }
  },);


 // print("Verify OTP: $otp for ${vm.phone}");
  
 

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