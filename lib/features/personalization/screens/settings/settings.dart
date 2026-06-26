import 'package:aqua_drop/common/widgets/custom_shapes/containers/wavy_header.dart';
import 'package:aqua_drop/features/personalization/screens/payment/payment.dart';
import 'package:aqua_drop/features/personalization/screens/upload/upload_products.dart';
import 'package:aqua_drop/features/shop/screens/all_products/all_products.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:aqua_drop/common/widgets/list_tiles/user_profile_tile.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/features/personalization/screens/address/address.dart';
import 'package:aqua_drop/features/personalization/screens/profile/profile.dart';
import 'package:aqua_drop/features/shop/screens/order/order.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';

import '../../../shop/screens/cart/cart.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //header
            UniWaveHeader(
              child: Column(
                children: [
                  //Appbar
                  UniAppBar(
                    title: Text(
                      "Account",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: UniColors.white),
                    ),
                  ),

                  //UserProfile
                  UserProfileTile(
                    onPressed: () => Get.to(() => const ProfileScreen()),
                  ),
                  const SizedBox(height: UniSizes.spaceBtwSection),
                ],
              ),
            ),

            //body
            Padding(
              padding: const EdgeInsets.all(UniSizes.defaultSpace),
              child: Column(
                children: [
                  //Menus
                  SettingsMenuTile(
                    icon: Iconsax.safe_home,
                    title: "My Address",
                    subTitle: "Set shopping delivery Address",
                    onTap: () => Get.to(() => const UserAddressScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.shopping_cart,
                    title: "My Cart",
                    subTitle: "Add, remove products and move to checkout",
                    onTap: () => Get.to(() => const CartScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.bag_tick,
                    title: "My Orders",
                    subTitle: "In-progress and Completed Orders",
                    onTap: () => Get.to(() => const OrderScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.document,
                    title: "Payment History",
                    subTitle: "Check your previous payments",
                    onTap: () => Get.to(() => const PaymentScreen()),
                  ),

                  SizedBox(height: UniSizes.spaceBtwSection),

                  UserRole.admin.name ==
                          UserController.instance.user.value.userRole
                      ? UniSectionHeading(
                          title: "Admin",
                          showActionButton: false,
                        )
                      : SizedBox.shrink(),

                  UserRole.admin.name ==
                          UserController.instance.user.value.userRole
                      ? SettingsMenuTile(
                          icon: Iconsax.cloud,
                          title: "Upload Products",
                          subTitle: "Click to add new products to the system",
                          onTap: () => Get.to(() => UploadProducts()),
                        )
                      : SizedBox.shrink(),
                  UserRole.admin.name ==
                          UserController.instance.user.value.userRole
                      ? SettingsMenuTile(
                          icon: Iconsax.edit,
                          title: "Manage Products",
                          subTitle: "Modify product data",
                          onTap: () => Get.to(
                            () => AllProductsScreen(title: 'Modify Products', ),
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(height: UniSizes.spaceBtwSection),
                  //Logout Btn
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>
                          UserController.instance.logoutWarningPopUp(),
                      child: const Text(UniTexts.logout),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
