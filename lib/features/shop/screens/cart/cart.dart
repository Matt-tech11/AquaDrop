import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/loaders/animation_loader.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/features/shop/screens/cart/widget/cart_items.dart';
import 'package:aqua_drop/features/shop/screens/checkout/checkout.dart';
import 'package:aqua_drop/navigation_menu.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;

    return Scaffold(
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text("Cart", style: Theme.of(context).textTheme.headlineSmall),
      ),

      //body
      body: Obx(() {
        final emptyWidget = UniAnimationLoaderWidget(
          text: "Whoops! Cart is EMPTY",
          animation: UniImages.emptyCart,
          showAction: true,
          actionText: "Lets's fill it",
          onActionPressed: () => Get.off(() => const NavigationMenu()),
        );

        if (controller.cartItems.isEmpty) {
          return emptyWidget;
        } else {
          return const SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(UniSizes.defaultSpace),

              //items in Cart
              child: UniCartItems(),
            ),
          );
        }
      }),

      //Check out btn
      bottomNavigationBar: controller.cartItems.isEmpty
          ? const SizedBox()
          : Padding(
              padding: const EdgeInsets.all(UniSizes.defaultSpace),
              child: ElevatedButton(
                onPressed: () => Get.to(() => const CheckoutScreen()),
                child: Obx(
                  () => Text(
                    "Move To Checkout ${controller.totalCartPrice.value.toStringAsFixed(2)}",
                  ),
                ),
              ),
            ),
    );
  }
}
