import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenController extends GetxController {
  RxDouble opacity = 0.0.obs;
  var check = false;

  @override
  void onInit() {
    super.onInit();

    Future.delayed(Duration(milliseconds: 300), () {
      fadeIn();
    });
    checkLogin();
  }

  void fadeIn() {
    opacity.value = 1.0;
  }

  Future<void> checkLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    check = prefs.getBool('isLoggedIn') ?? false;
  }
}
