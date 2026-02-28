import 'package:e_commerce/app/app_colors.dart';
import 'package:e_commerce/app/extensions/localization_extension.dart';
import 'package:e_commerce/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:e_commerce/features/auth/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _firstNameTEController = TextEditingController();
  final TextEditingController _lastNameTEController = TextEditingController();
  final TextEditingController _mobileTEController = TextEditingController();
  final TextEditingController _addressTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 24,),
              AppLogo(width: 80, height: 150,),
                SizedBox(height: 12,),
              Text('Create a new account', style: textTheme.titleLarge,),
              Text('Please complete your profile', style: textTheme.bodyLarge?.copyWith(color: Colors.grey)),
                SizedBox(height: 16,),


              TextFormField(
                controller: _emailTEController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(

                  hintText: 'Email',
                ),),
              SizedBox(height: 16,),
              TextFormField(
                controller: _firstNameTEController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: 'First Name',

                ),),
              SizedBox(height: 16,),
              TextFormField(
                controller: _lastNameTEController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(

                  hintText: 'Last Name',
                ),),
              SizedBox(height: 16,),
              TextFormField(
                controller: _mobileTEController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: 'Mobile Number',

                ),),
              SizedBox(height: 16,),

              TextFormField(
                controller: _addressTEController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(

                  hintText: 'Address',
                ),),
              SizedBox(height: 16,),
              TextFormField(
                controller: _passwordTEController,
                decoration: InputDecoration(
                  hintText: 'Password',

                ),),
              SizedBox(height: 16,),
              FilledButton(

                  onPressed: _onTapSignUpButton , child: Text('Sign Up')),

              SizedBox(height: 16,),
              TextButton(onPressed: _onTapBackToLoginButton, child: Text('Back to log In ') )


            ],
          ),
        ),
      )),
    );
  }

  void _onTapSignUpButton(){
    Navigator.pushNamed(context, VerifyOtpScreen.name,);
  }

  void _onTapBackToLoginButton(){
  Navigator.pop(context);
  }

  @override
  void dispose(){
    _emailTEController.dispose();
    _firstNameTEController.dispose();
    _lastNameTEController.dispose();
    _mobileTEController.dispose();
    _addressTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }

}

