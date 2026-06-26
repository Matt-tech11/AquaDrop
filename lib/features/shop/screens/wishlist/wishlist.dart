import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/icons/circular_icons.dart';
import 'package:aqua_drop/common/widgets/layout/grid_layout.dart';
import 'package:aqua_drop/common/widgets/loaders/animation_loader.dart';
import 'package:aqua_drop/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:aqua_drop/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:aqua_drop/features/shop/controllers/product/favourites_controller.dart';
import 'package:aqua_drop/navigation_menu.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/cloud_helper.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavouritesController());

    return Scaffold(
      appBar: UniAppBar(
        title: Text(
          "Wishlist",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          UniCircularIcon(
            icon: Iconsax.add,
            onPressed: () => Get.offAll(() => const NavigationMenu()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: Column(
            children: [
              //Products Grid
              Obx(
                () => FutureBuilder(
                  future: controller.favouriteProducts(),
                  builder: (context, snapshot) {
                    //handle empty wishlist
                    final emptyWidget = UniAnimationLoaderWidget(
                      text: "Whoops! Wishlist is Empty...",
                      animation: UniImages.emptyWishlist,
                      actionText: "Let's add some",
                      showAction: true,
                      onActionPressed: () =>
                          Get.offAll(() => const NavigationMenu()),
                    );

                    //cloud controller
                    final cloudController =
                        UnicloudHelperFuctions.checkingMultipleRecordState(
                          nothingFound: emptyWidget,
                          snapshot: snapshot,
                          loader: const UniVerticalProductShimmer(itemCount: 6),
                        );
                    if (cloudController != null) return cloudController;

                    //The products
                    final products = snapshot.data!;

                    return UniGridLayout(
                      itemCount: products.length,
                      itemBuilder: (_, index) =>
                          UniProductCardVertical(product: products[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
