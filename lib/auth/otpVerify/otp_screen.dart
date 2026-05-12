import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nikait_customer/auth/otpVerify/otpVerifyVm.dart';
import 'package:nikait_customer/auth/partner_reg/PartnerRegVm.dart';
import 'package:nikait_customer/auth/partner_reg/onboarding1.dart';
import 'package:nikait_customer/auth/phone_login/login.dart';
import 'package:nikait_customer/auth/phone_login/loginVM.dart';
import 'package:nikait_customer/data/model/otpVerifyReqResp.dart';
import 'package:nikait_customer/route/bottomNav.dart';
import 'package:nikait_customer/ui/home/home_page.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';
import '../../widgets/pin_code_field.dart';
import '../../theme/dracula_theme.dart';

class OtpScreen extends ConsumerStatefulWidget {
  final VoidCallback? onContinue;
  final String screen ;


  
 
  const OtpScreen({
    super.key,
    this.onContinue,
    this.screen = "",
  
  });

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  @override
  Widget build(BuildContext context) {

         final state = ref.watch(otpVerifyVMProvider);
      final vm = ref.watch(loginViewModelProvider.notifier);
       final partnervm = ref.watch(partnerRegVmProvider.notifier);

        ref.listen<UiState>(otpVerifyVMProvider, (previous, next) {


  if (previous?.isLoading != next.isLoading) {
    
    if (next.isLoading) {
      AppUtils.showLoader(context);
    } else {
      AppUtils.hideLoader(context);
    }
  }

  /// ❌ HANDLE ERROR
  if (next.error != null && previous?.error != next.error) {
  //  AppUtils.showToast(context, next.error!);
  }
});
  
    final TextEditingController otpController = TextEditingController();
    return Theme(
      data: draculaTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('OTP Verification')),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
          child : Text("OTP send to ${vm.countryCode} ${vm.phone}",
            style: TextStyle(color:Colors.white, fontSize: 22, fontFamily: "MavenPro", fontWeight: FontWeight.w500)),

        ),
              const SizedBox(height: 14),
              Center(
                child: PinCodeField(
                  length: 6,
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
                onPressed:  state.isLoading
    ? null
    : () {
       
  final otp = otpController.text;

  if (widget.screen == "Register") {
     ref.read(otpVerifyVMProvider.notifier).OtpVerify(
    context: context, 
    phone: vm.phone,
     countryCode: vm.countryCode,
    /// role: "salon",
      otp: otp, 
       onSuccess: () {
           //  FocusScope.of(context).unfocus();
             widget.onContinue?.call();
                  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const HomePage(),         
    ),
  );
 
  },); //  print("Partner Reg OTP: $otp for ${vm.phone}");
  }

  else if(widget.screen == "partnerReg"){
     ref.read(otpVerifyVMProvider.notifier).OtpVerify(
    context: context, 
    phone: partnervm.phone,
     countryCode: partnervm.countryCode,
      //role: "partner",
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
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (_) => const Onboarding2()),
    // );
       }
      else {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Bottomnav()),
    );
  }
 
  },
  ); //  print("Phone Login OTP: $otp for ${vm.phone}");
  }                         
  




 // print("Verify OTP: $otp for ${vm.phone}");
  
 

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
