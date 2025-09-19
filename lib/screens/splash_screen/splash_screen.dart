import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // Animation controller for rotation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1), // 1 rotation per second
    )..repeat(); // repeat infinitely

    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed('/onboarding1');
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // always dispose controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 124,
              height: 124,
              child: SvgPicture.asset('assets/images/splash.svg'),
            ),
            const SizedBox(height: 10),
            const TitleText(text: 'Theory test in my language'),
            const SizedBox(height: 5),
            const DescText(
              text:
                  'I must write the real test will be in English\nlanguage and this app just helps you to\nunderstand the materials in your\nlanguage',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 300),
            // Animated loading SVG
            RotationTransition(
              turns: _controller,
              child: SizedBox(
                width: 47,
                height: 49,
                child: SvgPicture.asset('assets/images/loading.svg'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
