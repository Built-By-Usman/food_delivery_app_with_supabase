import 'package:flutter/material.dart';
import 'package:food_delivery_app/controllers/main/MainScreenController.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import '../../components/AppColors.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final MainScreenController controller = Get.put(MainScreenController());

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        backgroundColor: AppColors().white,
        body: SafeArea(
          child: controller.pages[controller.index.value],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: AppColors().white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -3),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
            child: GNav(
              backgroundColor: AppColors().white,
              color: AppColors().grey,
              activeColor: AppColors().primary,
              tabBackgroundColor: AppColors().primary.withOpacity(0.1),
              gap: 8,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              selectedIndex: controller.index.value,
              tabs: const [
                GButton(icon: Icons.home_rounded, text: 'Home'),
                GButton(icon: Icons.favorite_rounded, text: 'Favorites'),
                GButton(icon: Icons.shopping_cart_rounded, text: 'Orders'),
                GButton(icon: Icons.person_rounded, text: 'Profile'),
              ],
              onTabChange: (value) {
                controller.index.value = value;
              },
            ),
          ),
        ),
      ),
    );
  }
}