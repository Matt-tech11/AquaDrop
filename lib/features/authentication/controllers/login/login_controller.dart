import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:aqua_drop/data/repositories/authentication/authentication_repository.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/helpers/network_manager.dart';
import 'package:aqua_drop/utils/popups/fullscreen_loader.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();
  final userController = Get.put(UserController());

  String gif = UniImages.waterLoader;

  //vars
  final email = TextEditingController();
  final password = TextEditingController();

  final rememberMe = false.obs;
  final hidePaswword = true.obs;

  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  //storage
  final localStorage = GetStorage();

  @override
  void onInit() {
    //auto load creds)
    if (localStorage.read("REMEMBER_ME_EMAIL") != null &&
        localStorage.read("REMEMBER_ME_PASSWORD") != null) {
      email.text = localStorage.read("REMEMBER_ME_EMAIL");
      password.text = localStorage.read("REMEMBER_ME_PASSWORD");
    }
    super.onInit();
  }

  emailAndPasswordlogin() async {
    try {
      //start loading
      UniFullScreenLoader.openLoadingDialog("Logging you in...", gif);

      //check internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //form validation
      if (!loginFormKey.currentState!.validate()) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //Check
      if (rememberMe.value) {
        localStorage.write("REMEMBER_ME_EMAIL", email.text.trim());
        localStorage.write("REMEMBER_ME_PASSWORD", password.text.trim());
      }

      //login user
      await AuthenticationRepository.instance.loginWithEmailAndPassword(
        email.text.trim(),
        password.text.trim(),
      );

      //Remove loader
      UniFullScreenLoader.stopLoading();

      //Redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      UniFullScreenLoader.stopLoading();
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
    }
  }

  //Google
  Future<void> googleSignIn() async {
    UniFullScreenLoader.openLoadingDialog("Logging you in", gif);

    final isConnected = await NetworkManager.instance.isConnected();
    if (!isConnected) {
      UniFullScreenLoader.stopLoading();
      return;
    }

    //Google Auth
    final userCredential = await AuthenticationRepository.instance
        .loginWithGoogle();

    //Save User
    await userController.saveUserRecord(userCredential);

    UniFullScreenLoader.stopLoading();

    AuthenticationRepository.instance.screenRedirect();
    try {} catch (e) {
      UniFullScreenLoader.stopLoading();
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
    }
  }
}
