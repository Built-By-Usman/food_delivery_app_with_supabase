import 'package:flutter/material.dart';
import 'package:food_delivery_app/controllers/main/CartScreenController.dart';
import 'package:food_delivery_app/widgets/MainButton.dart';
import 'package:get/get.dart';

import '../../components/AppColors.dart';
import '../../widgets/BackArrow.dart';
import '../../widgets/Loading.dart';
import '../../widgets/MyText.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CartScreenController controller = Get.put(CartScreenController());

    return Scaffold(
      backgroundColor: AppColors().white,
      body: Column(
        children: [
          const SizedBox(height: 20),

          // Header
          Padding(
            padding: const EdgeInsets.only(top: 60, left: 30),
            child: Row(
              children: [
                BackArrow(
                  color: AppColors().black,
                  arrowColor: AppColors().white,
                ),
                const SizedBox(width: 15),
                MyText(
                  text: 'Cart',
                  size: 20,
                  color: AppColors().grey,
                  weight: FontWeight.w500,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Cart list (scrollable)
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: Loading());
              } else if (controller.cartList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/empty cart.png',
                        width: MediaQuery.of(context).size.width * 0.6,
                        height: MediaQuery.of(context).size.height * 0.3,
                      ),
                      const SizedBox(height: 20),
                      MyText(
                        text: 'No item in cart',
                        size: 20,
                        color: AppColors().black,
                        weight: FontWeight.w700,
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.cartList.length,
                itemBuilder: (context, index) {
                  final item = controller.cartList[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    child: Row(
                      children: [
                        Image.network(
                          controller.getImagePublicUrl(item.itemImage),
                          width: MediaQuery.of(context).size.width * 0.2,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: item.itemName,
                                size: 18,
                                color: AppColors().black,
                                weight: FontWeight.w700,
                              ),
                              Obx(
                                () => MyText(
                                  text: '\$${item.totalPrice}',
                                  size: 16,
                                  color: AppColors().grey,
                                  weight: FontWeight.w600,
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  MyText(
                                    text: item.size,
                                    size: 14,
                                    color: AppColors().black,
                                    weight: FontWeight.w500,
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () => controller
                                            .removeItemQuantity(index),
                                        icon: const Icon(Icons.remove),
                                      ),
                                      Obx(
                                        () => MyText(
                                          text: item.quantity.value.toString(),
                                          size: 16,
                                          color: AppColors().black,
                                          weight: FontWeight.w700,
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () =>
                                            controller.addItemQuantity(index),
                                        icon: const Icon(Icons.add),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),

          // Bottom bill summary
          Obx(() {
            if (controller.cartList.isEmpty) {
              return SizedBox.shrink();
            }
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors().lightGrey,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  MyText(
                    text: 'Total Price: \$${controller.everyProductPrice}',
                    size: 16,
                    color: AppColors().black,
                    weight: FontWeight.bold,
                  ),
                  MyText(
                    text:
                        'Delivery Charges: \$${(controller.everyProductPrice * 20) / 100}',
                    size: 16,
                    color: AppColors().black,
                    weight: FontWeight.bold,
                  ),
                  MyText(
                    text:
                        'Total Bill: \$${controller.everyProductPrice + ((controller.everyProductPrice * 20) / 100)}',
                    size: 18,
                    color: AppColors().black,
                    weight: FontWeight.bold,
                  ),
                  const SizedBox(height: 12),
                  MainButton(
                    text: 'Order Now',
                    method: () {
                      controller.placeOrder();
                    },
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
