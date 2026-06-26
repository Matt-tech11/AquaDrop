import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/data/repositories/user/user_repository.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/features/personalization/screens/profile/profile.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/helpers/network_manager.dart';
import 'package:aqua_drop/utils/popups/fullscreen_loader.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class UpdateUserInfoController extends GetxController {
  static UpdateUserInfoController get instance => Get.find();

  final email = TextEditingController();
  final phoneNumber = TextEditingController();
  final gender = TextEditingController();
  final username = TextEditingController();
  final campusName = TextEditingController();
  GlobalKey<FormState> updateUserInfoFormKey = GlobalKey<FormState>();

  final userRepository = UserRepository.instance;
  final userController = UserController.instance;

  @override
  void onInit() {
    initializeFields();
    super.onInit();
  }

  Future<void> initializeFields() async {
    email.text = userController.user.value.email;
    phoneNumber.text = userController.user.value.phoneNumber;
    username.text = userController.user.value.username;
  }

  Future<void> updateUserInfo(
    String fieldName,
    TextEditingController controller,
  ) async {
    try {
      UniFullScreenLoader.openLoadingDialog(
        "We are updating your Information...",
        UniImages.waterLoader,
      );

      //check internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //form validation
      if (!updateUserInfoFormKey.currentState!.validate()) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      Map<String, dynamic> info = {fieldName: controller.text.trim()};
      await userRepository.updateUserSingleField(info);

      // Dynamically update the Rx user field
      userController.user.update((user) {
        if (user != null) {
          user.setFieldValue(fieldName, controller.text.trim());
        }
      });

      UniFullScreenLoader.stopLoading();

      UniLoaders.successSnackBar(
        title: "Congratulations",
        message: "Your $fieldName has been updated.",
      );

      Get.offAll(() => const ProfileScreen());
    } catch (e) {
      UniFullScreenLoader.stopLoading();
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
    }
  }

  @override
  void onClose() {
    email.dispose();
    phoneNumber.dispose();
    gender.dispose();
    username.dispose();
    campusName.dispose();
    super.onClose();
  }
}
