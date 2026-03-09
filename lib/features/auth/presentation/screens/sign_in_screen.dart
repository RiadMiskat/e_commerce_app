import 'package:e_commerce/app/app_colors.dart';
import 'package:e_commerce/app/extensions/localization_extension.dart';
import 'package:e_commerce/features/auth/data/models/login_request_model.dart';
import 'package:e_commerce/features/auth/presentation/controllers/login_controller.dart';
import 'package:e_commerce/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:e_commerce/features/auth/presentation/widgets/app_logo.dart';
import 'package:e_commerce/features/shared/presentation/widget/centered_circular_progress.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/controllers/auth_controller.dart';
import '../../../shared/presentation/screens/bottom_nav_holder_screen.dart';
import '../../../shared/presentation/widget/snack_bar_message.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = '/sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final LoginController _loginController = Get.find<LoginController> ();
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
              Text(context.localization.welcome, style: textTheme.titleLarge,),
              Text('Please enter your email and password', style: textTheme.bodyLarge?.copyWith(color: Colors.grey)),
                SizedBox(height: 16,),
              TextFormField(
                controller: _emailTEController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(

                  hintText: 'Email',
                ),),
                SizedBox(height: 16,),
              TextFormField(
                controller: _passwordTEController,
                decoration: InputDecoration(
                hintText: 'Password',

              ),),
              SizedBox(height: 16,),
              GetBuilder<LoginController>(
                builder: (_) {
                  return Visibility(
                    visible: _loginController.logInProgress == false,
                    replacement: CenteredCircularProgress(),
                    child: FilledButton(

                        onPressed: _onTapLogInButton , child: Text('Log In')),
                  );
                }
              ),

              SizedBox(height: 16,),
              TextButton(onPressed: _onTapSignUpButton, child: Text('Don\'t have an account? Sign Up') )


            ],
          ),
        ),
      )),
    );
  }

  void _onTapLogInButton(){
    //TODO: Validate form
  _signIn();
  }
  Future<void> _signIn() async {
    LoginRequestModel model = LoginRequestModel(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text);
       bool isSuccess = await _loginController.login(model);
    if (isSuccess) {
      await Get.find<AuthController>().saveUserData(
        _loginController.userModel!,
        _loginController.accessToken!,
      );
      Navigator.pushNamedAndRemoveUntil(
        context,
        BottomNavHolderScreen.name,
            (predicate) => false,
      );
    } else {
      showSnackBarMessage(context, _loginController.errorMessage!);
    }

  }

  void _onTapSignUpButton(){
    Navigator.pushNamed(context,SignUpScreen.name);
  }

  @override
  void dispose(){
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }

}

