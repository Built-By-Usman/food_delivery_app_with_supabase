import 'package:flutter/material.dart';
import 'package:food_delivery_app/widgets/Loading.dart';
import 'package:get/get.dart';

import '../../components/AppColors.dart';
import '../../controllers/main/OrderScreenController.dart';
import '../../models/OrdersModel.dart';
import '../../widgets/MyText.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderScreenController());

    return Scaffold(
      backgroundColor: AppColors().white,
      appBar: AppBar(
        title: MyText(
          text: 'My Orders',
          size: 20,
          color: AppColors().black,
          weight: FontWeight.bold,
        ),
        backgroundColor: AppColors().white,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: Loading());
        }

        if (controller.orders.isEmpty) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  'assets/images/empty orders.png',
                  width: 200,
                  height: 150,
                ),
              ),
              const SizedBox(height: 20),
              MyText(
                text: 'You haven\'t placed any order yet',
                size: 20,
                color: AppColors().black,
                weight: FontWeight.bold,
              ),
            ],
          );
        }

        return RefreshIndicator(
          color: AppColors().primary,
          onRefresh: () async {
            await controller.loadOrders();
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.orders.length,
            itemBuilder: (context, index) {
              final order = controller.orders[index];
              return InkWell(
                onTap: () => _showOrderDetailDialog(context, order),
                child: Card(
                  color: AppColors().white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: "Order #${order.orderId ?? ''}",
                          size: 16,
                          color: AppColors().black,
                          weight: FontWeight.w600,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              text: "Status: ${order.status}",
                              size: 14,
                              color: AppColors().black,
                              weight: FontWeight.w700,
                            ),
                            MyText(
                              text:
                              "Total: \$${order.totalPrice.toStringAsFixed(2)}",
                              size: 14,
                              color: AppColors().primary,
                              weight: FontWeight.bold,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Show preview of first 3 order items
                        SizedBox(
                          height: 60,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: order.items.length > 3
                                ? 3
                                : order.items.length,
                            separatorBuilder: (_, __) =>
                            const SizedBox(width: 10),
                            itemBuilder: (context, i) {
                              final item = order.items[i];
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  item.itemImage,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 60,
                                    height: 60,
                                    color: Colors.grey.shade200,
                                    child:
                                    const Icon(Icons.image_not_supported),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  void _showOrderDetailDialog(BuildContext context, OrderModel order) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: AppColors().white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyText(
                text: "Order #${order.orderId ?? ''}",
                size: 18,
                color: AppColors().black,
                weight: FontWeight.bold,
              ),
              const SizedBox(height: 10),
              MyText(
                text: "Status: ${order.status}",
                size: 14,
                color: AppColors().black,
                weight: FontWeight.w700,
              ),
              MyText(
                text: "Total: \$${order.totalPrice.toStringAsFixed(2)}",
                size: 14,
                color: AppColors().primary,
                weight: FontWeight.w600,
              ),
              const SizedBox(height: 20),

              // Order Items List
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: order.items.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, i) {
                    final item = order.items[i];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.itemImage,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 60,
                              height: 60,
                              color: Colors.grey.shade200,
                              child: const Icon(Icons.image_not_supported),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: item.itemName,
                                size: 16,
                                color: AppColors().black,
                                weight: FontWeight.w600,
                              ),
                              MyText(
                                text:
                                    "Qty: ${item.quantity}  •  Size: ${item.size}",
                                size: 14,
                                color: Colors.grey.shade700,
                                weight: FontWeight.w600,
                              ),
                              MyText(
                                text: "\$${item.totalPrice.toStringAsFixed(2)}",
                                size: 14,
                                color: AppColors().primary,
                                weight: FontWeight.bold,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors().primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Get.back(),
                child: MyText(
                  text: "Close",
                  size: 16,
                  color: AppColors().white,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
