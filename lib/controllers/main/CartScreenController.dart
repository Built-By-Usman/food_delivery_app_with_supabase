import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/components/Utils.dart';
import 'package:food_delivery_app/models/CartModel.dart';
import 'package:food_delivery_app/models/UserModel.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/OrdersModel.dart';

class CartScreenController extends GetxController {
  String userId = '';
  RxDouble everyProductPrice = 0.0.obs;
  final supabase = Supabase.instance.client;
  RxList<CartModel> cartList = <CartModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _onInit();
  }

  Future<void> _onInit() async {
    await loadPreference();
    await loadCart();
  }

  Future<void> loadPreference() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('userId') ?? '';
    print(userId);
  }

  Future<void> loadCart() async {
    isLoading.value = true;
    try {
      final response = await supabase
          .from('cart')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: true);

      cartList.value = (response as List)
          .map<CartModel>((data) => CartModel.fromMap(data))
          .toList();
      calculateEveryProductPrice();

      isLoading.value = false;
      print(cartList.length);
    } catch (e) {
      isLoading.value = false;
    }
  }

  String getImagePublicUrl(String path) {
    return supabase.storage.from('pictures').getPublicUrl('item/$path');
  }

  Future<void> addItemQuantity(int index) async {
    cartList[index].quantity.value++;
    calculateTotalPrice(index);

    await supabase
        .from('cart')
        .update({
          'quantity': cartList[index].quantity.value,
          // ❌ don’t send total_price
        })
        .eq('id', cartList[index].cartId!);

    calculateEveryProductPrice();
  }

  Future<void> removeItemQuantity(int index) async {
    if (cartList[index].quantity.value > 1) {
      cartList[index].quantity.value--;
      calculateTotalPrice(index);

      await supabase
          .from('cart')
          .update({
            'quantity': cartList[index].quantity.value,
          })
          .eq('id', cartList[index].cartId!);

      calculateEveryProductPrice();
    } else {
      await deleteItem(index);
    }
  }

  void calculateTotalPrice(int index) {
    double newPrice = cartList[index].price * cartList[index].quantity.value;
    cartList[index].totalPrice.value = newPrice;// ✅ always local
  }

  void calculateEveryProductPrice() {
    double total = 0.0;
    for (var item in cartList) {
      // Always recalc total for each item
      item.totalPrice.value = item.price * item.quantity.value;
      total += item.totalPrice.value;
    }
    everyProductPrice.value = total;
  }

  Future<void> deleteItem(int index) async {
    isLoading.value = true;
    try {
      final item = cartList[index];
      await supabase.from('cart').delete().eq('id', item.cartId!);
      cartList.removeAt(index);
      calculateEveryProductPrice();
    } catch (e) {
      Utils().mySnackBar('Error', 'An unexpected error occur');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> placeOrder() async {
    try {
      // 🔹 Fetch user profile
      final response = await supabase
          .from('users')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response == null) return;

      var user = UserModel.fromMap(response);

      // 🔹 Ensure user profile is complete
      if (user.address == '' || user.userPhone == '') {
        Get.dialog(
          Dialog(
            backgroundColor: AppColors().white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  MyText(
                    text: 'Complete profile',
                    size: 18,
                    color: AppColors().black,
                    weight: FontWeight.w700,
                  ),
                  const SizedBox(height: 10),
                  MyText(
                    text: 'Your Profile is missing some important information',
                    size: 14,
                    color: AppColors().black,
                    weight: FontWeight.w500,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Get.back(),
                        child: MyText(
                          text: 'Cancel',
                          size: 16,
                          color: AppColors().black,
                          weight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors().primary,
                        ),
                        onPressed: () {
                          Get.back();
                          Get.toNamed('/ProfileScreen');
                        },
                        child: MyText(
                          text: 'Go to profile',
                          size: 16,
                          color: AppColors().white,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
        return;
      }

      // 🔹 Start placing order
      isLoading.value = true;

      // Build order items
      final orderItems = cartList.map((item) => OrderItemModel(
        itemId: item.itemId,
        itemName: item.itemName,
        quantity: item.quantity.value,
        price: item.price,
        totalPrice: item.totalPrice.value,
        size: item.size,
        itemImage: item.itemImage,
      )).toList();

      final order = OrderModel(
        userId: userId,
        totalPrice: everyProductPrice.value,
        items: orderItems,
        status: 'pending',
        createdAt: DateTime.now(),
      );

      // 🔹 Insert into Supabase
      final orderResponse = await supabase
          .from('orders')
          .insert(order.toMap())
          .select();

      print('Order response: $orderResponse');

      if (orderResponse != null && (orderResponse as List).isNotEmpty) {
        // Clear cart on success
        await supabase.from('cart').delete().eq('user_id', userId);
        cartList.clear();
        everyProductPrice.value = 0.0;
        Utils().mySnackBar('Success', 'Order placed successfully');
      } else {
        Utils().mySnackBar('Error', 'Failed to place order');
      }
    } catch (e) {
      print('Insert error: $e');
      Utils().mySnackBar('Error', 'An unexpected error occurred');
    } finally {
      isLoading.value = false;
    }
  }

  }
