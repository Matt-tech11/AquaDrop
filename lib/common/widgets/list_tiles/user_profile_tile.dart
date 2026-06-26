import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/images/circular_image.dart';
import 'package:aqua_drop/common/widgets/shimmers/shimmer.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/utils/constants/colors.dart';

class UserProfileTile extends StatelessWidget {
  const UserProfileTile({super.key, this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return ListTile(
      leading: Obx(() {
        final networkImage = controller.user.value.profilePicture;
        final image = networkImage.isNotEmpty
            ? networkImage
            : "assets/images/profile/man.png";

        return controller.imageUploading.value
            ? const UniShimmerEffect(width: 50, height: 50, radius: 50)
            : UniCircularImage(
                padding: 0,
                isNetworkImage: networkImage.isNotEmpty,
                imageUrl: image,
                width: 50,
                height: 50,
              );
      }),
      title: Text(
        controller.user.value.fullName,
        style: Theme.of(
          context,
        ).textTheme.headlineSmall!.apply(color: UniColors.white),
      ),
      subtitle: Text(
        controller.user.value.email,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium!.apply(color: UniColors.white),
      ),
      trailing: IconButton(
        onPressed: onPressed,
        icon: const Icon(Iconsax.edit, color: UniColors.white),
      ),
    );
  }
}
