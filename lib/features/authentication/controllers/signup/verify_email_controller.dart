import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/success_screen/success_screen.dart';
import 'package:aqua_drop/data/repositories/authentication/authentication_repository.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();
  Timer? timer;

  //Send Email Automatically when screen is launched
  @override
  void onInit() {
    sendEmailVerification();

    try {
      setTimerForAutoRedirect();
    } catch (e) {
      timer?.cancel();
      if (kDebugMode) {
        print(e.toString());
      }
      return;
    }

    super.onInit();
  }

  //Send Email Verification link
  void sendEmailVerification() async {
    try {
      await AuthenticationRepository.instance.sendEmailVerification();
      UniLoaders.successSnackBar(
        title: "Email sent",
        message: "Please check your inbox and verify your email.",
      );
    } catch (e) {
      UniLoaders.errorSnackBar(title: "oh Snap!", message: e.toString());
    }
  }

  void setTimerForAutoRedirect() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;

      if (user?.emailVerified ?? false) {
        timer.cancel();
        Get.off(
          () => SuccessScreen(
            image: UniImages.succesfulEmailVerification,
            title: UniTexts.yourAccountCreatedSubTitle,
            subtitle: UniTexts.yourAccountCreatedTitle,
            onPressed: () => AuthenticationRepository.instance.screenRedirect(),
          ),
        );
      }
    });
  }

  //Manually Check if Email Verified
  void checkEmailVerificationStatus() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && currentUser.emailVerified) {
      Get.off(
        () => SuccessScreen(
          image: UniImages.succesfulEmailVerification,
          title: UniTexts.yourAccountCreatedSubTitle,
          subtitle: UniTexts.yourAccountCreatedTitle,
          onPressed: () => AuthenticationRepository.instance.screenRedirect(),
        ),
      );
    }
  }
}
