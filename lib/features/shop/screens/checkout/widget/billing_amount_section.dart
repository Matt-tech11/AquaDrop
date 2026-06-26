import 'package:aqua_drop/features/shop/controllers/order_controller.dart';
import 'package:flutter/material.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/pricing_calculator.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class UniBillingAmountSection extends StatelessWidget {
  const UniBillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final subTotal = cartController.totalCartPrice.value;

    return Column(
      children: [
        //SubTotal
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Subtotal", style: Theme.of(context).textTheme.bodyMedium),
            Text(
              "GHC${subTotal.toStringAsFixed(2)}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: UniSizes.spaceBtwItems / 2),

        //Tax fee
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Tax Fee", style: Theme.of(context).textTheme.bodyMedium),
            Text(
              "GHC${PricingCalculator.calculateTax(subTotal, "HO").toStringAsFixed(2)}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: UniSizes.spaceBtwItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Delivery Fee", style: Theme.of(context).textTheme.bodyMedium),
            Obx(
              () => Text(
                "GHC${OrderController.instance.deliveryFee.value.toStringAsFixed(2)}",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
        const SizedBox(height: UniSizes.spaceBtwItems / 2),

        //Order Total
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Order Total", style: Theme.of(context).textTheme.titleMedium),
            Obx(
              () => Text(
                "GHC${OrderController.instance.totalAmount.value.toStringAsFixed(2)}",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
        const SizedBox(height: UniSizes.spaceBtwItems / 2),
      ],
    );
  }
}
