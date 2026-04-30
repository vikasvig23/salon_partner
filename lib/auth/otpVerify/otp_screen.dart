import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nikait_customer/auth/otpVerify/otpVerifyVm.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';
import '../../widgets/pin_code_field.dart';
import '../../theme/dracula_theme.dart';

class OtpScreen extends ConsumerStatefulWidget {
  final VoidCallback? onContinue;

  
 
  const OtpScreen({
    super.key,
    this.onContinue,
  
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  @override
  Widget build(BuildContext context) {

         final state = ref.watch(otpVerifyVMProvider);
      final vm = ref.watch(otpVerifyVMProvider.notifier);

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
                onPressed:  state.isLoading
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
             widget.onContinue?.call();
              context.go('/home');
  },);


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
