import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:food_delivery_app/components/Utils.dart';
import 'package:food_delivery_app/models/CategoryModel.dart';
import 'package:food_delivery_app/models/ItemModel.dart';

class HomeScreenController extends GetxController {
  final supabase = Supabase.instance.client;

  RxList<CategoryModel> categoriesList = <CategoryModel>[].obs;
  RxList<ItemModel> itemList = <ItemModel>[].obs;
  RxList<ItemModel> filteredItemList = <ItemModel>[].obs;
  RxMap<String, String> signedUrls = <String, String>{}.obs;

  RxBool isLoading = false.obs;
  RxString selectedCategory = "All".obs;

  RxString name = ''.obs;
  RxString userId = ''.obs;
  RxString email = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadPreference();
    loadCategories();
    loadItems();
  }

  Future<void> loadPreference() async {
    var prefs = await SharedPreferences.getInstance();
    userId.value = prefs.getString('userId') ?? '';
    name.value = prefs.getString('userName') ?? 'Name';
    email.value = prefs.getString('userEmail') ?? 'email';
  }

  Future<void> loadCategories() async {
    try {
      final response = await supabase
          .from('categories')
          .select()
          .order('category_orders', ascending: true);

      categoriesList.value = response
          .map<CategoryModel>((data) => CategoryModel.fromMap(data))
          .toList();

      categoriesList.insert(0, CategoryModel(categoryName: 'All'));
      if (categoriesList.isNotEmpty && selectedCategory.value == 'All') {
        fetchFilteredItems();
      }
    } catch (e) {
      Utils().mySnackBar('Error', 'Failed to load categories: $e');
    }
  }

  void selectCategory(String categoryName) {
    selectedCategory.value = categoryName;
    fetchFilteredItems();

  }

  Future<void> loadItems() async {
    try {
      isLoading.value = true;
      final response = await supabase
          .from('items')
          .select()
          .order('item_created_at');

      itemList.value = response
          .map<ItemModel>((data) => ItemModel.fromMap(data))
          .toList();

      // Generate public URLs (no expiration, works everywhere)
      for (var item in itemList) {
        if (item.itemImage.isNotEmpty) {
          final url = supabase.storage
              .from('pictures')
              .getPublicUrl('item/${item.itemImage}');

          signedUrls[item.itemImage] = url;
        }
      }

      fetchFilteredItems();
    } catch (e) {
    } finally {
      isLoading.value = false;
    }
  }

  String getSignedUrl(String fileName) {
    return signedUrls[fileName] ?? '';
  }

  void fetchFilteredItems() {
    if (selectedCategory.value == 'All') {
      filteredItemList.value = itemList;
    } else {
      filteredItemList.value = itemList
          .where((item) =>
      (item.itemCategory ?? '').toLowerCase() ==
          (selectedCategory.value ?? '').toLowerCase())
          .toList();
    }
  }

  void searchItem(String query) {
    if (query.isEmpty) {
      fetchFilteredItems();
    } else {
      filteredItemList.value = itemList.where((item) {
        final name = item.itemName.toLowerCase();
        final category = item.itemCategory.toLowerCase();
        final search = query.toLowerCase();
        return name.contains(search) || category.contains(search);
      }).toList();
    }
  }

}
