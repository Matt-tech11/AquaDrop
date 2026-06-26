import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/utils/constants/colors.dart';

import '../../../../features/shop/screens/cart/cart.dart';

class UniCartCounterIcon extends StatelessWidget {
  const UniCartCounterIcon({super.key, this.iconColor});

  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CartController());

    return Stack(
      children: [
        IconButton(
          onPressed: () => Get.to(() => const CartScreen()),
          icon: Icon(Iconsax.shopping_bag, color: iconColor),
        ),
        Positioned(
          right: 0,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.8),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Obx(
                () => Text(
                  controller.noOfCartItems.value.toString(),
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                    color: UniColors.white,
                    fontSizeFactor: 1.0,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
