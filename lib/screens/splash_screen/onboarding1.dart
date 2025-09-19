import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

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
              child: SvgPicture.asset('assets/images/onboarding1.svg'),
            ),
            SizedBox(height: 20),
            TitleText(text: 'Best online courses\nin the world'),
            SizedBox(height: 10),
            DescText(
              text:
                  'Now you can learn anywhere, anytime, even if\nthere is no internet access!',
            ),
            SizedBox(height: 120),
            SizedBox(
              width: 327,
              height: 56,
              child: CustomElevatedButton(
                text: 'Next',
                onPressed: () {
                  Get.toNamed('/onboarding2');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
