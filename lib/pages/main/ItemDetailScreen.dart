import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_delivery_app/controllers/main/ItemDetailController.dart';
import 'package:food_delivery_app/widgets/Loading.dart';
import 'package:food_delivery_app/widgets/MainButton.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/widgets/BackArrow.dart';
import 'package:lottie/lottie.dart';

class ItemDetailScreen extends StatelessWidget {
  ItemDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    final String itemId = args['itemId'];

    ItemDetailScreenController controller = Get.put(
      ItemDetailScreenController(itemId: itemId),
    );

    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 40),
          SizedBox(
            height: 80,
            child: Stack(
              children: [
                Positioned(
                  top: 40,
                  left: 20,
                  child: Row(
                    children: [
                      BackArrow(
                        color: AppColors().black,
                        arrowColor: AppColors().white,
                      ),
                      const SizedBox(width: 15),
                      MyText(
                        text: 'Details',
                        size: 20,
                        color: AppColors().grey,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 Scrollable content
          Expanded(
            flex: 7,
            child: Obx(() {
              if (controller.item.value == null) {
                return Loading();
              }
              final item = controller.item.value!;
              return SingleChildScrollView(
                padding: const EdgeInsets.only(left: 20,right: 20,bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      controller.getImageUrl(item.itemImage),
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.3,
                      loadingBuilder: (context,child,loadingProgress){
                        if(loadingProgress==null)return child;
                        return Center(
                          child: Lottie.asset('assets/lottie/loading.json',width: 80,height: 80),
                        );
                      },
                    ),

                    const SizedBox(height: 30),

                    MyText(
                      text: item.itemName,
                      size: 22,
                      color: AppColors().black,
                      weight: FontWeight.bold,
                    ),

                    const SizedBox(height: 10),

                    MyText(
                      text: item.itemDescription,
                      size: 16,
                      color: AppColors().grey,
                      weight: FontWeight.w700,
                    ),

                    const SizedBox(height: 20),

                    // Rating / delivery row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Star.svg',
                              color: AppColors().primary,
                            ),
                            const SizedBox(width: 10),
                            MyText(
                              text: '4.7',
                              size: 14,
                              color: AppColors().grey,
                              weight: FontWeight.w600,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Car.svg',
                              color: AppColors().primary,
                            ),
                            const SizedBox(width: 10),
                            MyText(
                              text: 'Free',
                              size: 14,
                              color: AppColors().grey,
                              weight: FontWeight.w600,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Watch.svg',
                              color: AppColors().primary,
                            ),
                            const SizedBox(width: 10),
                            MyText(
                              text: '20 min',
                              size: 14,
                              color: AppColors().grey,
                              weight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Sizes row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        MyText(
                          text: 'Sizes:',
                          size: 18,
                          color: AppColors().black,
                          weight: FontWeight.w700,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Obx(() {
                            final currentItem = controller.item.value;
                            if (currentItem == null ||
                                currentItem.itemSizes.isEmpty) {
                              return MyText(
                                text: 'No sizes available',
                                size: 14,
                                color: AppColors().grey,
                                weight: FontWeight.bold,
                              );
                            }

                            // 🔹 Each size chip reacts independently
                            return SizedBox(
                              height: 40,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: currentItem.itemSizes.length,
                                itemBuilder: (context, index) {
                                  final size = currentItem.itemSizes[index];
                                  return Obx(() {
                                    final bool isSelected =
                                        size.size ==
                                        controller.selectedSize.value;
                                    return GestureDetector(
                                      onTap: () =>
                                          controller.selectSize(size.size),
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? AppColors().primary.withOpacity(
                                                  0.7,
                                                )
                                              : AppColors().primary.withOpacity(
                                                  0.1,
                                                ),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          border: Border.all(
                                            color: AppColors().primary,
                                          ),
                                        ),
                                        child: MyText(
                                          text:
                                              '${size.size} - \$${size.price}',
                                          size: 14,
                                          color: AppColors().black,
                                          weight: FontWeight.w600,
                                        ),
                                      ),
                                    );
                                  });
                                },
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ),

          // 🔹 Bottom expandable container
          Obx(() {
            if (controller.item.value == null) {
              return SizedBox.shrink(); // hide while loading
            }

            return Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  color: AppColors().lightGrey,
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 10,
                      right: 20,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors().black,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Minus button
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors().primary,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    controller.removeItemQuantity();
                                  },
                                  icon: Icon(
                                    Icons.remove,
                                    color: AppColors().black,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 10),

                              // Quantity text
                              Obx(
                                () => MyText(
                                  text: controller.itemQuantity.value
                                      .toString(),
                                  size: 22,
                                  color: AppColors().white,
                                  weight: FontWeight.w700,
                                ),
                              ),

                              const SizedBox(width: 10),

                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors().primary,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    controller.addItemQuantity();
                                  },
                                  icon: Icon(Icons.add, color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 20,
                      left: 30,
                      child: Obx(
                        () => MyText(
                          text:
                              '\$${controller.totalPrice.value.toStringAsFixed(2)}',
                          size: 30,
                          color: AppColors().black,
                          weight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 30,
                      left: 0,
                      right: 0,
                      child: MainButton(
                        text: 'Add to Cart',
                        method: () {
                          controller.addToCart();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
