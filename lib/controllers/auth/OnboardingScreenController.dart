import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnboardingScreenController extends GetxController{
  RxInt pageIndex=0.obs;
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();
    pageController=PageController();
  }
  void nextPage(){
    if(pageIndex.value<2){
      pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.ease);
    }
    else{
      Get.offAllNamed('/LoginScreen');
    }
  }
  void skip(){
    Get.offAllNamed('/LoginScreen');
  }
  void onPageChanged(int index){
    pageIndex.value=index;
  }
}