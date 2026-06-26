import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/shimmers/shimmer.dart';
import 'package:aqua_drop/common/widgets/products/cart/cart_menu.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';

class UniHomeAppBar extends StatelessWidget {
  const UniHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserController());
    return UniAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            UniTexts.homeAppBarTitle,
            style: Theme.of(
              context,
            ).textTheme.labelMedium!.apply(color: UniColors.grey),
          ),
          Obx(() {
            if (controller.profileLoading.value) {
              return const UniShimmerEffect(width: 80, height: 15);
            } else {
              return Text(
                controller.user.value.fullName,
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall!.apply(color: UniColors.white),
              );
            }
          }),
        ],
      ),
      actions: const [UniCartCounterIcon(iconColor: UniColors.white)],
    );
  }
}
