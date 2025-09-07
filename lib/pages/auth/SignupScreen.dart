import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/controllers/auth/SignupScreenController.dart';
import 'package:food_delivery_app/widgets/BackArrow.dart';
import 'package:food_delivery_app/widgets/Loading.dart';
import 'package:food_delivery_app/widgets/LoginAndSignUpContainer.dart';
import 'package:food_delivery_app/widgets/MainButton.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import 'package:food_delivery_app/widgets/MyTextField.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final SignupScreenController controller = Get.put(SignupScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().backGround,
      body: Stack(
        children: [
          Column(
            children: [
              Stack(
                children: [
                  Image.asset('assets/images/Ellipse 1007.png'),
                  Positioned(
                    top: 60,
                    left: 30,
                    child: BackArrow(
                      color: AppColors().white,
                      arrowColor: AppColors().black,
                    ),
                  ),
                  Center(
                    child: SafeArea(
                      child: Column(
                        children: [
                          const SizedBox(height: 60),
                          MyText(
                            text: 'Sign Up',
                            size: 20,
                            color: AppColors().white,
                            weight: FontWeight.bold,
                          ),
                          const SizedBox(height: 7),
                          MyText(
                            text: 'Please sign up to get started',
                            size: 16,
                            color: AppColors().white,
                            weight: FontWeight.w700,
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: LoginAndSignUpContainer(
                  widget: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            MyText(
                              text: 'Name',
                              size: 14,
                              color: AppColors().black,
                              weight: FontWeight.w100,
                            ),
                            const SizedBox(height: 5),
                            MyTextField(
                              isPassword: false,
                              textEditingController:
                                  controller.nameEditingController,
                              hint: 'Name',
                              color: AppColors().textField,
                              filled: true,
                              radius: 10,
                            ),
                            const SizedBox(height: 10),
                            MyText(
                              text: 'Email',
                              size: 14,
                              color: AppColors().black,
                              weight: FontWeight.w100,
                            ),
                            const SizedBox(height: 5),
                            MyTextField(
                              isPassword: false,
                              textEditingController:
                                  controller.emailEditingController,
                              hint: 'Email',
                              color: AppColors().textField,
                              filled: true,
                              radius: 10,
                            ),
                            const SizedBox(height: 10),
                            MyText(
                              text: 'Password',
                              size: 14,
                              color: AppColors().black,
                              weight: FontWeight.w100,
                            ),
                            const SizedBox(height: 5),
                            MyTextField(
                              isPassword: true,
                              textEditingController:
                                  controller.passwordEditingController,
                              hint: 'Password',
                              color: AppColors().textField,
                              filled: true,
                              radius: 10,
                            ),
                            const SizedBox(height: 10),
                            MyText(
                              text: 'Confirm Password',
                              size: 14,
                              color: AppColors().black,
                              weight: FontWeight.w100,
                            ),
                            const SizedBox(height: 5),
                            MyTextField(
                              isPassword: true,
                              textEditingController:
                                  controller.confirmPasswordEditingController,
                              hint: 'Confirm Password',
                              color: AppColors().textField,
                              filled: true,
                              radius: 10,
                            ),
                            const SizedBox(height: 20),

                            // Main button — still usable while overlay will block taps when loading
                            MainButton(
                              text: 'Sign Up',
                              method: () => controller.signUp(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          Obx(() {
            if (!controller.isLoading.value) return const SizedBox.shrink();
            return Loading();
          }),
        ],
      ),
    );
  }
}
