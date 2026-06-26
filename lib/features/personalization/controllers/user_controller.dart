import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:aqua_drop/data/repositories/authentication/authentication_repository.dart';
import 'package:aqua_drop/data/repositories/user/user_repository.dart';
import 'package:aqua_drop/features/authentication/screens/login/login.dart';
import 'package:aqua_drop/features/personalization/models/user_model.dart';
import 'package:aqua_drop/features/personalization/screens/profile/widget/re_authenticate_user_login_form.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/network_manager.dart';
import 'package:aqua_drop/utils/popups/fullscreen_loader.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final userRepository = Get.put(UserRepository());

  final hidePassword = false.obs;
  final imageUploading = false.obs;
  final profileLoading = false.obs;
  Rx<UserModel> user = UserModel.empty().obs;

  final verifyEmail = TextEditingController();
  final verifyPassword = TextEditingController();
  GlobalKey<FormState> reAuthFormKey = GlobalKey<FormState>();

  final _authInstance = AuthenticationRepository.instance;

  @override
  void onInit() {
    super.onInit();
    fetchUserRecord();
  }

  //get user
  Future<void> fetchUserRecord() async {
    try {
      profileLoading.value = true;
      final user = await userRepository.fetchUserDetails();
      this.user(user);
    } catch (e) {
      user(UserModel.empty());
    } finally {
      profileLoading.value = false;
    }
  }

  //save user
  Future<void> saveUserRecord(UserCredential? userCredentials) async {
    try {
      //Refresh user recall
      await fetchUserRecord();

      if (user.value.id.isEmpty) {
        if (userCredentials != null) {
          //Extracting user info
          final nameParts = UserModel.nameParts(
            userCredentials.user!.displayName ?? "",
          );

          final username = UserModel.generateUsername(
            userCredentials.user!.displayName ?? "",
          );

          //Map Data
          final user = UserModel(
            id: userCredentials.user!.uid,
            firstName: nameParts[0],
            lastName: nameParts.length > 1
                ? nameParts.sublist(1).join(" ")
                : "",
            username: username,
            email: userCredentials.user!.email ?? "",
            phoneNumber: userCredentials.user!.phoneNumber ?? "",
            userRole: UserRole.client.name,
            profilePicture: userCredentials.user!.photoURL ?? "",
          );

          //save user data
          await userRepository.saveUSerRecord(user);
        }
      }
    } catch (e) {
      UniLoaders.warningSnackBar(
        title: "Data not saved",
        message:
            "Something went wrong while saving your information. Please try again.",
      );
    }
  }

  //Delete Account Warning
  void deleteAccountWarningPopup() {
    Get.defaultDialog(
      contentPadding: const EdgeInsets.all(UniSizes.md),
      title: "Delete Account",
      middleText:
          "Are you sure you want to delete your account permanently? This action is not reversible.",
      confirm: ElevatedButton(
        onPressed: () async => deleteUserAccount(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          side: const BorderSide(color: Colors.red),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: UniSizes.lg),
          child: Text("Delete"),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
        child: const Text("Cancel"),
      ),
    );
  }

  void logoutWarningPopUp() {
    Get.defaultDialog(
      contentPadding: const EdgeInsets.all(UniSizes.md),
      title: "Logout Account",
      middleText: "Are you sure you want to logout your account?",
      confirm: ElevatedButton(
        onPressed: () async => _authInstance.logout(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          side: const BorderSide(color: Colors.red),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: UniSizes.lg),
          child: Text("Logout"),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
        child: const Text("Cancel"),
      ),
    );
  }

  //Delete User Account
  Future<void> deleteUserAccount() async {
    try {
      UniFullScreenLoader.openLoadingDialog(
        "Processing...",
        UniImages.waterLoader,
      );

      final provider = _authInstance.authUser!.providerData
          .map((e) => e.providerId)
          .first;

      if (provider.isNotEmpty) {
        //re verify
        if (provider == "google.com") {
          await _authInstance.loginWithGoogle();
          await _authInstance.deleteAccount();
          UniFullScreenLoader.stopLoading();
          Get.offAll(() => const LoginScreen());
        } else if (provider == 'password') {
          UniFullScreenLoader.stopLoading();
          Get.to(() => const ReAuthLoginForm());
        }
      }
    } catch (e) {
      UniFullScreenLoader.stopLoading();
      UniLoaders.warningSnackBar(title: "Oh Snap!", message: e.toString());
    }
  }

  //reAuthUser
  Future<void> reAuthenticateEmailAndPasswordUser() async {
    try {
      UniFullScreenLoader.openLoadingDialog(
        "Processing...",
        UniImages.waterLoader,
      );

      //check internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      if (!reAuthFormKey.currentState!.validate()) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      await _authInstance.reAuthenticateEmailAndPasswordUser(
        verifyEmail.text.trim(),
        verifyPassword.text.trim(),
      );
      await _authInstance.deleteAccount();

      UniFullScreenLoader.stopLoading();
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      UniFullScreenLoader.stopLoading();
      UniLoaders.warningSnackBar(title: "Oh Snap!", message: e.toString());
    }
  }

  //Upload Profile Picture
  uploadUserProfilePicture() async {
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
        maxHeight: 512,
        maxWidth: 512,
      );

      if (image != null) {
        imageUploading.value = true;
        //upload image and return path
        final imageUrl = await userRepository.uploadImage(
          "Users/Images/Profile/",
          image,
        );

        //update userRecord
        Map<String, dynamic> json = {"ProfilePicture": imageUrl};
        await userRepository.updateUserSingleField(json);

        //passing data to Rx<UserModel>
        user.value.profilePicture = imageUrl;
        user.refresh();

        UniLoaders.successSnackBar(
          title: "Congratulations",
          message: "Your Profile Image has been updated!",
        );
      }
    } catch (e) {
      UniLoaders.warningSnackBar(title: "Oh Snap!", message: e.toString());
    } finally {
      imageUploading.value = false;
    }
  }
}
