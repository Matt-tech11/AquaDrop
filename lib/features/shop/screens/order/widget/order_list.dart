import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/loaders/animation_loader.dart';
import 'package:aqua_drop/features/shop/controllers/order_controller.dart';
import 'package:aqua_drop/features/shop/screens/order/widget/single_order.dart';
import 'package:aqua_drop/navigation_menu.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/cloud_helper.dart';

class UniOrderListItems extends StatelessWidget {
  const UniOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderController());

    return FutureBuilder(
      future: controller.fetchUserOrders(),
      builder: (_, snapshot) {
        final emptyWidget = UniAnimationLoaderWidget(
          text: "Whoops! No Orders found",
          animation: UniImages.emptyOrder,
          showAction: true,
          actionText: "Let's fill it",
          onActionPressed: () => Get.off(() => const NavigationMenu()),
        );

        final cloudController =
            UnicloudHelperFuctions.checkingMultipleRecordState(
              snapshot: snapshot,
              nothingFound: emptyWidget,
            );
        if (cloudController != null) return cloudController;
        final orders = snapshot.data!;

        return ListView.separated(
          itemCount: orders.length,
          shrinkWrap: true,
          separatorBuilder: (_, __) =>
              const SizedBox(height: UniSizes.spaceBtwItems),
          itemBuilder: (_, index) => UniSingleOrder(order: orders[index]),
        );
      },
    );
  }
}
