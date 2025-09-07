import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/controllers/main/HomeScreenController.dart';
import 'package:food_delivery_app/widgets/Loading.dart';
import 'package:food_delivery_app/widgets/MyText.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeScreenController controller = Get.put(HomeScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors().textField,
                        radius: 25,
                        child: SvgPicture.asset('assets/icons/User.svg'),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: 'Delivered to',
                            size: 14,
                            color: AppColors().primary,
                            weight: FontWeight.w500,
                          ),
                          MyText(
                            text: 'Halal Food Office',
                            size: 12,
                            color: AppColors().black,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(
                        '/CartScreen',
                        arguments: {'userId': controller.userId.value},
                      );
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.black,
                      radius: 25,
                      child: SvgPicture.asset('assets/icons/cart.svg'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // 🔹 Greeting
              Obx(
                () => RichText(
                  text: TextSpan(
                    text: 'Hey ${controller.name.value}, ',
                    style: TextStyle(color: AppColors().grey, fontSize: 13),
                    children: [
                      TextSpan(
                        text: 'Good Afternoon',
                        style: TextStyle(
                          color: AppColors().black,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // 🔹 Search Bar
              TextField(
                cursorColor: AppColors().black,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  hintText: 'Search dishes, restaurants',
                  hintStyle: const TextStyle(fontSize: 13),
                  fillColor: AppColors().textField,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  Get.find<HomeScreenController>().searchItem(value);
                },
              ),

              const SizedBox(height: 15),

              // 🔹 Categories + Grid
              Expanded(
                child: Obx(
                  () => Column(
                    children: [
                      // Categories
                      SizedBox(
                        height: 70,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.categoriesList.length,
                          itemBuilder: (context, index) {
                            final category = controller.categoriesList[index];
                            final isSelected =
                                controller.selectedCategory.value ==
                                category.categoryName;

                            return GestureDetector(
                              onTap: () {
                                controller.selectCategory(
                                  category.categoryName,
                                );
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 10,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors().primary
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    category.categoryName,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 10),

                      Expanded(
                        child: controller.isLoading.value
                            ? Loading()
                            : GridView.builder(
                                itemCount: controller.filteredItemList.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount:
                                          MediaQuery.of(context).size.width >
                                              600
                                          ? 3 // ✅ tablet or wide screen = 3 per row
                                          : 2, // ✅ phone = 2 per row
                                      crossAxisSpacing: 10,
                                      mainAxisSpacing: 10,
                                      childAspectRatio:
                                          MediaQuery.of(context).size.width >
                                              600
                                          ? 0.8 // ✅ wider items on large screen
                                          : 0.6, // ✅ taller items on small screen
                                    ),
                                itemBuilder: (context, index) {
                                  final item =
                                      controller.filteredItemList[index];
                                  return GestureDetector(
                                    onTap: () {
                                      Get.toNamed(
                                        '/ItemDetailScreen',
                                        arguments: {'itemId': item.itemId},
                                      );
                                    },
                                    child: Card(
                                      color: AppColors().white,
                                      elevation: 2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Stack(
                                          children: [
                                            Column(
                                              children: [
                                                // ✅ make image scale dynamically
                                                Container(
                                                  width: double.infinity,
                                                  height:
                                                      MediaQuery.of(
                                                            context,
                                                          ).size.width >
                                                          600
                                                      ? 160
                                                      : 130,
                                                  clipBehavior: Clip.antiAlias,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                  ),
                                                  child: item.itemImage.isEmpty
                                                      ? const Icon(
                                                          Icons.broken_image,
                                                          size: 50,
                                                          color: Colors.grey,
                                                        )
                                                      : Image.network(
                                                          controller
                                                              .getSignedUrl(
                                                                item.itemImage,
                                                              ),
                                                          fit: BoxFit.fill,
                                                          errorBuilder:
                                                              (
                                                                context,
                                                                error,
                                                                stackTrace,
                                                              ) => const Icon(
                                                                Icons
                                                                    .broken_image,
                                                                size: 50,
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                          loadingBuilder:
                                                              (
                                                                context,
                                                                child,
                                                                loadingProgress,
                                                              ) {
                                                                if (loadingProgress ==
                                                                    null)
                                                                  return child;
                                                                return Center(
                                                                  child: Lottie.asset(
                                                                    'assets/lottie/loading.json',
                                                                    width: 100,
                                                                    height: 80,
                                                                  ),
                                                                );
                                                              },
                                                        ),
                                                ),
                                                const SizedBox(height: 10),
                                                MyText(
                                                  align: TextAlign.center,
                                                  text: item.itemName,
                                                  size: 15,
                                                  color: AppColors().black,
                                                  weight: FontWeight.w800,
                                                ),
                                                const SizedBox(height: 5),
                                                MyText(
                                                  align: TextAlign.center,
                                                  text: item.itemDescription,
                                                  size: 12,
                                                  color: AppColors().grey,
                                                  weight: FontWeight.w500,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                            Positioned(
                                              left: 10,
                                              bottom: 3,
                                              child: MyText(
                                                text:
                                                    '\$${item.itemSizes.first.price}',
                                                size: 18,
                                                color: AppColors().black,
                                                weight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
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
            ],
          ),
        ),
      ),
    );
  }
}
