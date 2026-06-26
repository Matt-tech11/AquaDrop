import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/images/circular_image.dart';
import 'package:aqua_drop/common/widgets/shimmers/shimmer.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/features/personalization/controllers/update_user_info_controller.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/features/personalization/screens/profile/widget/change_addition_info.dart';
import 'package:aqua_drop/features/personalization/screens/profile/widget/change_name.dart';
import 'package:aqua_drop/features/personalization/screens/profile/widget/profile_menu.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/formatters/formatters.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    final updateController = Get.put(UpdateUserInfoController());

    return Scaffold(
      //appbar
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          "Profile",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),

      //body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: Column(
            children: [
              //Profile Picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Obx(() {
                      final networkImage = controller.user.value.profilePicture;
                      final image = networkImage.isNotEmpty
                          ? networkImage
                          : UniImages.user;

                      return controller.imageUploading.value
                          ? const UniShimmerEffect(
                              width: 80,
                              height: 80,
                              radius: 80,
                            )
                          : UniCircularImage(
                              isNetworkImage: networkImage.isNotEmpty,
                              imageUrl: image,
                              width: 80,
                              height: 80,
                            );
                    }),
                    TextButton(
                      onPressed: () => controller.uploadUserProfilePicture(),
                      child: const Text(
                        "Change Profile Picture",
                        style: TextStyle(fontSize: UniSizes.fontSizeMd),
                      ),
                    ),
                  ],
                ),
              ),

              //Details
              const SizedBox(height: UniSizes.spaceBtwItems / 2),
              const Divider(),
              const SizedBox(height: UniSizes.spaceBtwItems),

              //Heading Profile info
              const UniSectionHeading(
                title: "Profile Information",
                showActionButton: false,
              ),
              const SizedBox(height: UniSizes.spaceBtwItems),

              ProfileMenu(
                title: "Name",
                value: controller.user.value.fullName,
                onPressed: () => Get.to(() => const ChangeNameScreen()),
              ),

              ProfileMenu(
                title: "Username",
                value: controller.user.value.username,
                onPressed: () => Get.to(
                  () => ChangeAdditionInfo(
                    title: "Change Username",
                    fieldName: "Username",
                    textController: updateController.username,
                    labelText: "Username",
                  ),
                ),
              ),

              const SizedBox(height: UniSizes.spaceBtwItems),
              const Divider(),
              const SizedBox(height: UniSizes.spaceBtwItems),

              //Heading Personal info
              const UniSectionHeading(
                title: "Personal Information",
                showActionButton: false,
              ),
              const SizedBox(height: UniSizes.spaceBtwItems),

              ProfileMenu(
                title: "UserID",
                value: controller.user.value.id,
                icon: Iconsax.copy,
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(text: controller.user.value.id),
                  );
                  UniLoaders.successSnackBar(
                    title: "Copied!",
                    message: "User ID copied to clipboard",
                  );
                },
              ),
              ProfileMenu(
                title: "Email",
                value: controller.user.value.email,
                onPressed: () => Get.to(
                  () => ChangeAdditionInfo(
                    title: "Change Email",
                    fieldName: "Email",
                    textController: updateController.email,
                    labelText: "Email",
                  ),
                ),
              ),
              ProfileMenu(
                title: "Phone Number",
                value: Formatters.formatPhoneNumber(
                  controller.user.value.phoneNumber,
                ),
                onPressed: () => Get.to(
                  () => ChangeAdditionInfo(
                    title: "Change Phone Number",
                    fieldName: "PhoneNumber",
                    textController: updateController.phoneNumber,
                    labelText: "Phone Number",
                  ),
                ),
              ),

              const Divider(),
              const SizedBox(height: UniSizes.spaceBtwItems),

              //Btn to delete account
              Center(
                child: TextButton(
                  onPressed: () => controller.deleteAccountWarningPopup(),
                  child: const Text(
                    "Close Account",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: UniSizes.fontSizeMd,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
