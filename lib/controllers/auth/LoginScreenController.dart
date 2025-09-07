import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/components/Utils.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import '../../models/UserModel.dart';

class LoginScreenController extends GetxController {
  RxBool isLoading = false.obs;
  TextEditingController emailEditingController = TextEditingController();
  TextEditingController passwordEditingController = TextEditingController();

  final supabase = Supabase.instance.client;

  void login() {
    isLoading.value = true;
    String email = emailEditingController.text.trim();
    String password = passwordEditingController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Enter all details.');
    } else if (!GetUtils.isEmail(email)) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Please enter a valid email.');
    } else {
      confirmLogin(email, password);
    }
  }

  Future<void> confirmLogin(String email, String password) async {
    try {
      // Try to login
      final res = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = res.user;
      if (user == null) {
        isLoading.value = false;
        Utils().mySnackBar('Error', 'Invalid login attempt.');
        return;
      }

      // If user has confirmed email
      if (user.emailConfirmedAt != null) {
        // 2. Fetch user profile
        final response = await supabase
            .from('users')
            .select()
            .eq('id', user.id)
            .single();

        if (response.isNotEmpty) {
          UserModel userModel = UserModel.fromMap(response);

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('userId', userModel.userId ?? '');
          await prefs.setString('userName', userModel.userName);
          await prefs.setString('userEmail', userModel.userEmail);
          await prefs.setBool('isLoggedIn', true);

          isLoading.value = false;
          Utils().mySnackBar('Success', 'Login successful!');
          Get.offAllNamed('/MainScreen');
        } else {
          isLoading.value = false;
          Utils().mySnackBar('Error', 'User data not found.');
        }
      }
    } on AuthException catch (e) {
      isLoading.value = false;

      // 🔹 Catch unverified email error from Supabase
      if (e.message.contains("Email not confirmed")) {
        Get.bottomSheet(
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: AppColors().white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 20),
                Image.asset(
                  'assets/images/Mail Illustration.png',
                  width: 150,
                  height: 150,
                ),
                const SizedBox(height: 25),
                MyText(
                  text: 'Please verify your email address',
                  size: 18,
                  color: AppColors().black,
                  weight: FontWeight.bold,
                ),
                const SizedBox(height: 12),
                MyText(
                  text:
                      'Your email is not verified. Please check your inbox and verify before logging in.',
                  size: 13,
                  color: AppColors().grey,
                  weight: FontWeight.w600,
                  align: TextAlign.center,
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(
                            color: AppColors().black,
                            width: 1.5,
                          ),
                        ),
                      ),
                      child: MyText(
                        text: 'Cancel',
                        size: 14,
                        color: AppColors().black,
                        weight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors().primary,
                      ),
                      onPressed: () async {
                        isLoading.value=true;
                        try {
                          await supabase.auth.resend(
                            type: OtpType.signup,
                            email: email,
                          );
                          isLoading.value=false;
                          Get.back();
                          Utils().mySnackBar(
                            "Verification",
                            "Verification link sent to your email.",
                          );
                        } catch (err) {
                          isLoading.value=false;
                          Utils().mySnackBar(
                            "Error",
                            "Failed to resend verification: $err",
                          );
                        }
                      },
                      child: MyText(
                        text: 'Resend Verification Link',
                        size: 14,
                        color: AppColors().white,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      } else if (e.message.contains('Invalid login credentials')) {
        Utils().mySnackBar('Error', 'Incorrect email or password.');
      } else {
        Utils().mySnackBar('Error', e.message);
      }
    } catch (e) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Unexpected error: $e');
    }
  }
}
