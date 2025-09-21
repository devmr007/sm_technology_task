import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_technology/screens/home/main_home.dart';
import 'package:sm_technology/screens/sign_up/sign_up.dart';
import 'package:sm_technology/screens/sing_in/forgot_password.dart';
import 'package:sm_technology/screens/sing_in/new_password.dart';
import 'package:sm_technology/screens/sing_in/sign_in.dart';
import 'package:sm_technology/screens/sing_in/verify_otp.dart';
import 'package:sm_technology/screens/splash_screen/onboarding1.dart';
import 'package:sm_technology/screens/splash_screen/onboarding2.dart';
import 'package:sm_technology/screens/splash_screen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Figtree'),
      initialRoute: '/main_home',
      getPages: [
        GetPage(name: '/splash', page: () => SplashScreen()),
        GetPage(name: '/onboarding', page: () => SplashScreen()),
        GetPage(name: '/onboarding1', page: () => Onboarding1()),
        GetPage(name: '/onboarding2', page: () => Onboarding2()),
        GetPage(name: '/sing_in', page: () => SignIn()),
        GetPage(name: '/forgot_password', page: () => ForgotPassword()),
        GetPage(name: '/verify_otp', page: () => VerifyOtp()),
        GetPage(name: '/new_password', page: () => NewPassword()),
        GetPage(name: '/sign_up', page: () => SignUp()),
        GetPage(name: '/main_home', page: () => MainHome()),
      ],
    );
  }
}
