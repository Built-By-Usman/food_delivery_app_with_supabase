import 'package:food_delivery_app/components/Utils.dart';
import 'package:food_delivery_app/models/CartModel.dart';
import 'package:food_delivery_app/models/ItemModel.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ItemDetailScreenController extends GetxController {
  final String itemId;
  final supabase = Supabase.instance.client;
  Rx<ItemModel?> item = Rx<ItemModel?>(null);
  RxString selectedSize = ''.obs;
  RxInt itemQuantity = 1.obs;
  RxDouble totalPrice = 0.0.obs;

  ItemDetailScreenController({required this.itemId});

  @override
  void onInit() {
    super.onInit();
    loadItemData();
  }

  Future<void> loadItemData() async {
    try {
      final response = await supabase
          .from('items')
          .select()
          .eq('id', itemId)
          .maybeSingle();

      if (response != null) {
        item.value = ItemModel.fromMap(response);
        selectedSize.value = item.value!.itemSizes[0].size;
        calculateTotalPrice();
      }
    } catch (e) {
      print('Error loading item data: $e');
      Utils().mySnackBar('Unexpected Error', e.toString());
    }
  }

  String getImageUrl(String url) {
    return supabase.storage.from('pictures').getPublicUrl('item/$url');
  }

  void selectSize(String newSize) {
    selectedSize.value = newSize;
    calculateTotalPrice();
  }

  void addItemQuantity() {
    itemQuantity.value++;
    calculateTotalPrice();
  }

  void removeItemQuantity() {
    if (itemQuantity.value > 1) {
      itemQuantity.value--;
      calculateTotalPrice();
    } else {
      Utils().mySnackBar('Error', 'At least one quantity is required');
    }
  }

  void calculateTotalPrice() {
    final selected = item.value!.itemSizes.firstWhere(
      (size) => size.size == selectedSize.value,
      orElse: () => item.value!.itemSizes.first,
    );
    totalPrice.value = itemQuantity.value * selected.price.toDouble();
  }

  Future<void> addToCart() async {
    try {
      final selected = item.value!.itemSizes.firstWhere(
        (size) => size.size == selectedSize.value,
        orElse: () => item.value!.itemSizes.first,
      );

      final cartItem = CartModel(
        itemId: itemId,
        userId: supabase.auth.currentUser!.id,
        itemName: item.value!.itemName,
        quantity: itemQuantity.value,
        size: selected.size,
        price: selected.price,
        totalPrice: totalPrice.value,
        itemImage: item.value!.itemImage,
      );
      await supabase.from('cart').insert(cartItem.toMap());
      Get.toNamed('CartScreen');
      Utils().mySnackBar('Success', 'Item Added to Cart');
    } catch (e) {
      Utils().mySnackBar('Error', 'Failed to add to cart$e');
      print('Failed to add to cart$e');
    }
  }
}
