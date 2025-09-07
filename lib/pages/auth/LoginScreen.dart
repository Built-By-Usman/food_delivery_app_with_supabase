import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/widgets/Loading.dart';
import 'package:food_delivery_app/widgets/LoginAndSignUpContainer.dart';
import 'package:food_delivery_app/widgets/MainButton.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import 'package:food_delivery_app/widgets/MyTextField.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../components/AppColors.dart';
import '../../controllers/auth/LoginScreenController.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginScreenController controller = Get.put(LoginScreenController());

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
                  SizedBox(
                    width: double.infinity,
                    child: SafeArea(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 60),
                          MyText(
                            text: 'Login',
                            size: 20,
                            color: AppColors().white,
                            weight: FontWeight.bold,
                          ),
                          const SizedBox(height: 7),
                          MyText(
                            text: 'Please sign in to your existing account',
                            size: 16,
                            color: AppColors().white,
                            weight: FontWeight.w700,
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: LoginAndSignUpContainer(
                  widget: Padding(
                    padding: const EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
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
                          const SizedBox(height: 20),
                          MainButton(
                            text: 'Login',
                            method: () {
                              controller.login();
                            },
                          ),
                          const SizedBox(height: 20),
                          Center(
                            child: RichText(
                              text: TextSpan(
                                text: "Don't have an account? ",
                                style: TextStyle(color: AppColors().black),
                                children: [
                                  TextSpan(
                                    text: "Sign Up",
                                    style: TextStyle(
                                      color: AppColors().primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Get.toNamed('/SignupScreen');
                                      },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),


          //Loading
          Obx(() {
            if (!controller.isLoading.value) return const SizedBox.shrink();
            return Loading();
          }),
        ],
      ),
    );
  }
}
