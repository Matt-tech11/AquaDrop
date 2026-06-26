import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/products/product_cards/product_with_quality_add_and_remove_btn.dart';
import 'package:aqua_drop/common/widgets/text/product_price_text.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/features/shop/screens/cart/widget/cart_item.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class UniCartItems extends StatelessWidget {
  const UniCartItems({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;

    return Obx(
      () => ListView.separated(
        shrinkWrap: true,
        separatorBuilder: (_, __) =>
            const SizedBox(height: UniSizes.spaceBtwSection),
        itemCount: cartController.cartItems.length,
        itemBuilder: (_, index) => Obx(() {
          final item = cartController.cartItems[index];

          return Column(
            children: [
              //Cart Item
              UniCartIem(cartItem: item),

              if (showAddRemoveButtons)
                const SizedBox(height: UniSizes.spaceBtwItems),

              //Add and Remove Btn with Total Price
              if (showAddRemoveButtons)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        //Space
                        const SizedBox(width: 70),

                        //Add and Remove btn
                        UniProductQualityWithAddAndRemoveButton(
                          quantity: item.quantity,
                          add: () => cartController.addOneToCart(item),
                          remove: () => cartController.removeOneToCart(item),
                        ),
                      ],
                    ),

                    //Price
                    UniProductPriceText(
                      price: (item.price * item.quantity).toStringAsFixed(2),
                    ),
                  ],
                ),
            ],
          );
        }),
      ),
    );
  }
}
