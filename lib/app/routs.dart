import 'package:e_commerce/features/products/presentation/screens/product_details_screen.dart';
import 'package:e_commerce/features/products/presentation/screens/product_list_screen.dart';
import 'package:e_commerce/features/shared/data/models/category_model.dart';
import 'package:flutter/material.dart';
import '../features/auth/presentation/screens/sign_in_screen.dart';
import '../features/auth/presentation/screens/sign_up_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/verify_otp_screen.dart';
import '../features/shared/presentation/screens/bottom_nav_holder_screen.dart';

Route<dynamic>? Function(RouteSettings)? onGenerateRoute = (RouteSettings settings) {
  late Widget screen;
  if (settings.name == SplashScreen.name) {
    screen = SplashScreen();
  } else if (settings.name == SignInScreen.name) {
    screen = SignInScreen();
  } else if (settings.name == SignUpScreen.name) {
    screen = SignUpScreen();
  } else if (settings.name == VerifyOtpScreen.name) {
    final email = settings.arguments as String;
    screen = VerifyOtpScreen(email: email);
  }
  else if (settings.name ==   BottomNavHolderScreen.name) {
    screen = BottomNavHolderScreen();
  }
  else if (settings.name ==  ProductListScreen.name) {
    final CategoryModel category  = settings.arguments as CategoryModel;
    screen =ProductListScreen(category : category);
  }
  else if (settings.name ==  ProductDetailsScreen.name) {
  final String productId  = settings.arguments as String;
    screen =ProductDetailsScreen(productId: productId);
  }
  return MaterialPageRoute(builder: (ctx) => screen);
};