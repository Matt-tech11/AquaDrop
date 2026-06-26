import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:aqua_drop/features/authentication/screens/login/login.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  //vars
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  //Updating Current Index when page scroll
  void updatePageIndicator(index) => currentPageIndex.value = index;
  //Jump to the specific dot selected
  void dotNavigationClick(index) {
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
  }

  //Move to next page
  void nextPage() {
    if (currentPageIndex.value == 2) {
      final storage = GetStorage();

      if (kDebugMode) {
        print("==============Get Storage===========");
        print(storage.read("isFirstTime"));
      }

      storage.write("isFirstTime", false);

      Get.to(() => const LoginScreen());
    } else {
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }

  //Skip and jump to last page
  void skipPage() {
    Get.to(() => const LoginScreen());
  }
}
