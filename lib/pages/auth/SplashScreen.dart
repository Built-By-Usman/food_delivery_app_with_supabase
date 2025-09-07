import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/controllers/auth/SplashScreenController.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  SplashScreenController controller = Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(milliseconds: 2600), () {
      if (controller.check) {
        Get.offAllNamed('/MainScreen');
      } else {
        Get.offNamed('OnboardingScreen');
      }
    });

    return Scaffold(
      backgroundColor: AppColors().white,
      body: Stack(
        children: [
          Center(child: Image.asset('assets/images/Logo.png')),
          Obx(
            () => AnimatedOpacity(
              opacity: controller.opacity.value,
              duration: Duration(seconds: 2),
              curve: Curves.easeIn,
              child: Image.asset('assets/images/Ellipse 1005.png'),
            ),
          ),

          Positioned(
            bottom: 0,
            right: 0,
            child: Obx(
              () => AnimatedOpacity(
                opacity: controller.opacity.value,
                duration: Duration(seconds: 2),
                curve: Curves.easeIn,
                child: Image.asset('assets/images/Ellipse 1006.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
