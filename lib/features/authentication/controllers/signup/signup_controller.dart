import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/data/repositories/authentication/authentication_repository.dart';
import 'package:aqua_drop/data/repositories/user/user_repository.dart';
import 'package:aqua_drop/features/authentication/screens/signup/verify_email.dart';
import 'package:aqua_drop/features/personalization/models/user_model.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/helpers/network_manager.dart';
import 'package:aqua_drop/utils/popups/fullscreen_loader.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();
  //text
  final email = TextEditingController();
  final username = TextEditingController();
  final lastName = TextEditingController();
  final firstName = TextEditingController();
  final password = TextEditingController();
  final phoneNumber = TextEditingController();

  //obx var
  final hidePassword = true.obs;
  final privacyPolicy = true.obs;

  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  signup() async {
    try {
      //start loading
      UniFullScreenLoader.openLoadingDialog(
        "We are processing your Information...",
        UniImages.waterLoader,
      );

      //check internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //form validation
      if (!signupFormKey.currentState!.validate()) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //Privacy check
      if (!privacyPolicy.value) {
        UniLoaders.warningSnackBar(
          title: "Accept Privavcy Policy",
          message:
              "In order to create an account, you must have read and accepted the Privacy Policy & Terms of Use.",
        );
        UniFullScreenLoader.stopLoading();
        return;
      }

      //Register user
      final userCredential = await AuthenticationRepository.instance
          .registerWithEmailAndPassword(
            email.text.trim(),
            password.text.trim(),
          );

      //Save auth user data in firestore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        lastName: lastName.text.trim(),
        firstName: firstName.text.trim(),
        username: username.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: "",
        userRole: UserRole.client.name,
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUSerRecord(newUser);

      //Show success screen
      UniLoaders.successSnackBar(
        title: "Congratulations",
        message: "Your account has been created! Verify email to continue.",
      );

      //Move to verify Email
      Get.to(() => VerifyEmailScreen(email: email.text.trim()));
    } catch (e) {
      //Remove loader
      UniFullScreenLoader.stopLoading();

      //show error
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
    }
  }
}
