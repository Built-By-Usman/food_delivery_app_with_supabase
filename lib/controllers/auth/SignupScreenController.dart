import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:food_delivery_app/components/Utils.dart';

class SignupScreenController extends GetxController {

  RxBool isLoading = false.obs;

  final TextEditingController nameEditingController = TextEditingController();
  final TextEditingController emailEditingController = TextEditingController();
  final TextEditingController passwordEditingController =
      TextEditingController();
  final TextEditingController confirmPasswordEditingController =
      TextEditingController();

  final supabase = Supabase.instance.client;

  void signUp() {
    isLoading.value = true;
    String name = nameEditingController.text.trim();
    String email = emailEditingController.text.trim();
    String password = passwordEditingController.text.trim();
    String confirmPassword = confirmPasswordEditingController.text.trim();

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Enter all Details');
    } else if (!GetUtils.isEmail(email)) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Please write correct Email');
    } else if (password != confirmPassword) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Password Mismatch');
      confirmPasswordEditingController.clear();
    } else if (password.length < 6) {
      isLoading.value = false;
      Utils().mySnackBar(
        'Error',
        'Password must be at least 6 characters long',
      );
      confirmPasswordEditingController.clear();
    } else if (!RegExp(r'[A-Z]').hasMatch(password)) {
      isLoading.value = false;
      Utils().mySnackBar(
        'Error',
        'Password must contain at least one uppercase letter',
      );
      confirmPasswordEditingController.clear();
    } else if (!RegExp(r'[0-9]').hasMatch(password)) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Password must contain at least one number');
      confirmPasswordEditingController.clear();
    } else if (!RegExp(r'[!@#\$&*~]').hasMatch(password)) {
      isLoading.value = false;
      Utils().mySnackBar(
        'Error',
        'Password must contain at least one special character',
      );
      confirmPasswordEditingController.clear();
    } else {
      confirmSignUp(name, email, password);
    }
  }

  Future<void> confirmSignUp(String name, String email, String password) async {
    try {
      // 1. Create user in Supabase Auth
      final res = await supabase.auth.signUp(
        email: email,
        password: password,
        emailRedirectTo:
            'https://zkyttylzkfwbsauxwksx.supabase.co/auth/v1/callback', // <-- set in dashboard
      );

      final user = res.user;
      if (user == null) {
        isLoading.value = false;
        Utils().mySnackBar('Error', 'Failed to create user');
        return;
      }

      // 2. Insert into users table (extra fields)
      await supabase.from('users').insert({
        'id': user.id,
        'name': name,
        'email': email,
      });

      Utils().mySnackBar(
        'Success',
        'Account created! Please verify your email to log in.',
      );

      await Future.delayed(Duration(seconds: 4), () {
        isLoading.value = false;
        Get.back();
      });
    } on AuthException catch (e) {
      isLoading.value = false;
      if (e.message.contains('already registered')) {
        Utils().mySnackBar('Signup Error', 'This email is already registered.');
      } else {
        Utils().mySnackBar('Signup Error', e.message);
      }
    } catch (e) {
      isLoading.value = false;
      Utils().mySnackBar('Error', 'Unexpected error: $e');
    }
  }
}
