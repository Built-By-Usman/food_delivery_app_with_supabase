import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/OrdersModel.dart';

class OrderScreenController extends GetxController {
  final supabase = Supabase.instance.client;
  RxBool isLoading = false.obs;
  RxList<OrderModel> orders = <OrderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  Future<void> loadOrders() async {
    try {
      isLoading.value = true;

      final response = await supabase
          .from('orders')
          .select()
          .eq('user_id', supabase.auth.currentUser!.id)
          .order('created_at', ascending: false);

      orders.value = (response as List)
          .map((order) => _mapOrderWithPublicUrls(order))
          .toList();
    } catch (e) {
      print('Error loading orders: $e');
    } finally {
      isLoading.value = false;
    }
  }

  OrderModel _mapOrderWithPublicUrls(Map<String, dynamic> order) {
    // replace with your actual bucket name
    const bucketName = 'pictures';

    final orderModel = OrderModel.fromMap(order);

    for (var item in orderModel.items) {
      if (item.itemImage.isNotEmpty) {
        // Case 1: If bucket is public
        final publicUrl = supabase.storage
            .from(bucketName)
            .getPublicUrl('item/${item.itemImage.trim()}');

        item.itemImage = publicUrl;
        print("Image URL generated: ${item.itemImage}");
      }
    }

    return orderModel;
  }
}
