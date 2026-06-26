import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/features/shop/controllers/order_controller.dart';
import 'package:aqua_drop/features/shop/screens/cart/widget/cart_items.dart';
import 'package:aqua_drop/features/shop/screens/checkout/widget/billing_address_section.dart';
import 'package:aqua_drop/features/shop/screens/checkout/widget/billing_amount_section.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final subTotal = cartController.totalCartPrice.value;
    final orderController = OrderController.instance;

    final isDark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          "Checkout Review",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: Column(
            children: [
              //items in Cart
              const UniCartItems(showAddRemoveButtons: false),
              const SizedBox(height: UniSizes.spaceBtwSection),

              // //Coupon Textfield
              // const UniCouponTextField(),
              // const SizedBox(height: UniSizes.spaceBtwSection),

              //Billing Section
              UniRoundedContainer(
                padding: const EdgeInsets.all(UniSizes.md),
                showBorder: true,
                backgroundColor: isDark ? UniColors.dark : UniColors.white,
                child: Column(
                  children: [
                    //Address
                    UniBillingAddressSection(),
                    SizedBox(height: UniSizes.spaceBtwItems),

                    //Select avaliable location for delivery
                    Obx(() {
                      return DropdownButtonFormField<String>(
                        value: orderController.selectedTown.value.isEmpty
                            ? null
                            : orderController.selectedTown.value,
                        hint: const Text("Select delivery location"),
                        items: orderController.townsWithFees.keys.map((town) {
                          final price = orderController.townsWithFees[town]!;
                          return DropdownMenuItem<String>(
                            value: town,
                            child: Text(
                              "$town (GHC${price.toStringAsFixed(2)})",
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            orderController.selectTown(value);
                          }
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Delivery Town",
                        ),
                      );
                    }),

                    SizedBox(height: UniSizes.spaceBtwItems),
                    //Divider
                    Divider(),

                    //Pricing
                    UniBillingAmountSection(),
                    SizedBox(height: UniSizes.spaceBtwItems),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(UniSizes.defaultSpace),
        child: Obx(() {
          Future.delayed(Duration.zero, () {
            orderController.calculateTotal(subTotal);
          });

          return ElevatedButton(
            onPressed: subTotal > 0
                ? () => orderController.processOrder(
                    orderController.totalAmount.value,
                  )
                : () => UniLoaders.warningSnackBar(
                    title: "Empty Cart",
                    message: "Add items to cart in order to proceed.",
                  ),
            child: Text(
              "Checkout ₵${orderController.totalAmount.value.toStringAsFixed(2)}",
            ),
          );
        }),
      ),
    );
  }
}
