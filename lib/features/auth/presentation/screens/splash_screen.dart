import 'package:e_commerce/app/asset_paths.dart';
import 'package:e_commerce/app/extensions/localization_extension.dart';
import 'package:e_commerce/app/utils/app_version_service.dart';
import 'package:e_commerce/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:e_commerce/features/auth/presentation/widgets/app_logo.dart';
import 'package:e_commerce/features/shared/presentation/screens/bottom_nav_holder_screen.dart';
import 'package:e_commerce/features/shared/presentation/widget/language_change_switch.dart';
import 'package:e_commerce/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String name = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _moveToNestScreen();

  }

  Future<void>_moveToNestScreen() async {
     await Future.delayed(const Duration(seconds: 3));
     Navigator.pushReplacementNamed(context, BottomNavHolderScreen.name);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: Center(
       child: Column(
         mainAxisSize: MainAxisSize.min,
         children: [
           Spacer(),
          AppLogo(),
           
           Spacer(),
           CircularProgressIndicator(),
           const SizedBox(height: 12),
           Text('Version ${AppVersionService.currentAppVersion}'),

           const SizedBox(height: 16),


         ],
       ),
      ),
    );
  }
}

