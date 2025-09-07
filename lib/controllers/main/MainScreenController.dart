import 'package:food_delivery_app/pages/main/FavouriteScreen.dart';
import 'package:food_delivery_app/pages/main/HomeScreen.dart';
import 'package:food_delivery_app/pages/main/OrderScreen.dart';
import 'package:food_delivery_app/pages/main/ProfileScreen.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainScreenController extends GetxController {
  RxInt index = 0.obs;
  String userId = "";

  var pages = <dynamic>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initPages();
  }

  Future<void> _initPages() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('userId') ?? '';



    pages.value = [
      HomeScreen(),
      FavouriteScreen(),
      OrderScreen(),
      ProfileScreen(),
    ];
  }
}