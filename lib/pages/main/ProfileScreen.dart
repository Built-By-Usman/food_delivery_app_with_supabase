import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/controllers/main/ProfileScreenController.dart';
import 'package:food_delivery_app/widgets/Loading.dart';
import 'package:food_delivery_app/widgets/MainButton.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import 'package:food_delivery_app/widgets/MyTextField.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileScreenController controller = Get.put(
      ProfileScreenController(),
    );

    return Scaffold(
      backgroundColor: AppColors().white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Loading();
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 80,
                      backgroundImage:AssetImage('assets/images/avatar.jpg',),
                    ),
                  ),

                  const SizedBox(height: 40),

                  MyText(
                    text: 'Full Name',
                    size: 18,
                    color: AppColors().black,
                    weight: FontWeight.w500,
                  ),
                  const SizedBox(height: 10),
                  MyTextField(
                    hint: 'Enter full name',
                    color: AppColors().textField,
                    filled: true,
                    radius: 10,
                    textEditingController: controller.fullNameController,
                    isPassword: false,
                  ),

                  const SizedBox(height: 20),

                  MyText(
                    text: 'Email',
                    size: 18,
                    color: AppColors().black,
                    weight: FontWeight.w500,
                  ),
                  const SizedBox(height: 10),
                  MyTextField(
                    hint: 'Enter email',
                    color: AppColors().textField,
                    filled: true,
                    radius: 10,
                    textEditingController: controller.emailController,
                    isPassword: false,
                  ),

                  const SizedBox(height: 20),

                  MyText(
                    text: 'Phone No',
                    size: 18,
                    color: AppColors().black,
                    weight: FontWeight.w500,
                  ),
                  const SizedBox(height: 10),
                  MyTextField(
                    hint: 'Enter phone number',
                    color: AppColors().textField,
                    filled: true,
                    radius: 10,
                    textEditingController: controller.phoneController,
                    isPassword: false,
                  ),

                  const SizedBox(height: 20),

                  MyText(
                    text: 'Address',
                    size: 18,
                    color: AppColors().black,
                    weight: FontWeight.w500,
                  ),
                  const SizedBox(height: 10),
                  MyTextField(
                    hint: 'Enter address',
                    color: AppColors().textField,
                    filled: true,
                    radius: 10,
                    textEditingController: controller.addressController,
                    isPassword: false,
                  ),

                  const SizedBox(height: 30),

                  MainButton(
                    text: 'Update Profile',
                    method: controller.updateProfile,
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}