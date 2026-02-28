import 'package:e_commerce/app/app_colors.dart';
import 'package:e_commerce/app/extensions/localization_extension.dart';
import 'package:e_commerce/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:e_commerce/features/auth/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  static const String name = '/verify-otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {

  final TextEditingController _otpTEController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 60,),
              AppLogo(width: 100, height: 150,),
              SizedBox(height: 40,),
              Text('Verify OTP', style: textTheme.titleLarge,),
              Text('A 6 digits OTP has been sent to your email adderss', style: textTheme.bodyLarge?.copyWith(color: Colors.grey)),
              SizedBox(height: 16,),
              PinCodeTextField(
               length: 6,
                obscureText: false,
                keyboardType: TextInputType.number,
                pinTheme: PinTheme(
                  shape:  PinCodeFieldShape.box,
                ),
                animationType: AnimationType.fade,
                animationDuration: Duration(milliseconds: 300),


                appContext: context,
                controller: _otpTEController,

              ),

              SizedBox(height: 16,),
              FilledButton(

                  onPressed: _onTapVerifyInButton , child: Text('Verify')),

              SizedBox(height: 16,),
              TextButton(onPressed:_onTapBackToLoginButton, child: Text('Back to login') )


            ],
          ),
        ),
      )),
    );
  }

  void _onTapVerifyInButton(){

  }

  void _onTapBackToLoginButton(){
    Navigator.pushReplacementNamed(context,SignUpScreen.name,);
  }

  @override
  void dispose(){

    _otpTEController.dispose();
    super.dispose();
  }

}

