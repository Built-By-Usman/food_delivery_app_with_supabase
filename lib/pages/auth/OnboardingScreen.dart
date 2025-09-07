import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/controllers/auth/OnboardingScreenController.dart';
import 'package:food_delivery_app/widgets/MainButton.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import 'package:food_delivery_app/widgets/MyTextField.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  OnboardingScreenController controller = Get.put(OnboardingScreenController());

  final List<Map<String, String>> onboardingData = [
    {
      "title": "All your favorites",
      "subtitle":
          "Get all your loved foods in one once place,\nyou just place the order we do the rest",
      "image": "assets/images/onboard1.jpeg",
    },
    {
      "title": "Fast Delivery",
      "subtitle":
          "Get all your loved foods in one once place,\nyou just place the order we do the rest",
      "image": "assets/images/onboard2.jpeg",
    },
    {
      "title": "Free delivery offers",
      "subtitle":
          "Get all your loved foods in one once place,\nyou just place the orer we do the rest",
      "image": "assets/images/onboard3.jpeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().white,
      body: SafeArea(
        child: Column(
          children: [



            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                itemCount: onboardingData.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(onboardingData[index]["image"]!),
                      SizedBox(height: 20),
                      MyText(
                        text: onboardingData[index]["title"]!,
                        size: 20,
                        color: AppColors().black,
                        weight: FontWeight.bold,
                      ),
                      SizedBox(height: 10),
                      MyText(
                        text: onboardingData[index]["subtitle"]!,
                        size: 16,
                        color: AppColors().grey,
                        weight: FontWeight.w600,
                      ),
                    ],
                  );
                },
              ),
            ),




            SizedBox(height: 20),

            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  onboardingData.length,
                  (index) => Container(
                    margin: EdgeInsets.all(4),
                    width: controller.pageIndex.value == index ? 16 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: controller.pageIndex.value == index
                          ? AppColors().primary
                          : AppColors().grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),



            SizedBox(height: 20),



            Obx(
              () => MainButton(
                text: controller.pageIndex.value + 1 == onboardingData.length
                    ? 'Get Started'
                    : 'Next',
                method: () {
                  controller.nextPage();
                },
              ),
            ),



            SizedBox(height: 10),

            MyText(
              text: 'Skip',
              size: 18,
              color: AppColors().grey,
              weight: FontWeight.w700,
              method: () {
                controller.skip();
              },
            ),




          ],
        ),
      ),
    );
  }
}
