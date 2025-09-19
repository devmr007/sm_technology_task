import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 327,
              height: 327,
              child: SvgPicture.asset('assets/images/onboarding2.svg'),
            ),
            SizedBox(height: 20),
            TitleText(text: 'Explore your new skill\ntoday'),
            SizedBox(height: 10),
            DescText(
              text:
                  'Our platform is designed to help you explore\nnew skills. Let’s learn & grow with Eduline!',
            ),
            SizedBox(height: 120),
            SizedBox(
              width: 327,
              height: 56,
              child: CustomElevatedButton(
                text: 'Get Started',
                onPressed: () {
                  Get.toNamed('/sing_in');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
