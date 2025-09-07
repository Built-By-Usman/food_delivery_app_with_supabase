import 'package:flutter/cupertino.dart';
import 'package:food_delivery_app/components/Utils.dart';
import 'package:food_delivery_app/models/UserModel.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreenController extends GetxController {
  final supabase = Supabase.instance.client;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  Rx<UserModel?> user = Rx<UserModel?>(null);
  RxBool isLoading = false.obs;

  String userId = "";

  @override
  void onInit() {
    super.onInit();
    initUser();
  }

  Future<void> initUser() async {
    await loadPreference();
    await loadUserData();
  }

  Future<void> loadPreference() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('userId') ?? '';
  }

  Future<void> loadUserData() async {
    isLoading.value = true;
    try {
      final response = await supabase
          .from('users')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response != null) {
        user.value = UserModel.fromMap(response);

        // Prefill controllers with user data
        fullNameController.text = user.value?.userName ?? '';
        emailController.text = user.value?.userEmail ?? '';
        phoneController.text = user.value?.userPhone ?? '';
        addressController.text = user.value?.address ?? '';
      }
    } catch (e) {
      Utils().mySnackBar('Error', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    if (userId.isEmpty) {
      Utils().mySnackBar('Error', 'User ID not found');
      return;
    }

    isLoading.value = true;
    try {
      final updates = {
        'name': fullNameController.text.trim(),
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        'address': addressController.text.trim(),
      };

      await supabase.from('users').update(updates).eq('id', userId);

      await loadUserData();

      Utils().mySnackBar('Success', 'Profile updated successfully');
    } catch (e) {
      Utils().mySnackBar('Error', 'Failed to update profile');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.onClose();
  }
}