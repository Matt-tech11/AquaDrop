import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/brand/brand_card.dart';
import 'package:aqua_drop/common/widgets/products/sortable/sortable_products.dart';
import 'package:aqua_drop/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:aqua_drop/features/shop/controllers/brand_controller.dart';
import 'package:aqua_drop/features/shop/models/brand/brand_model.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/cloud_helper.dart';

class BrandProducts extends StatelessWidget {
  const BrandProducts({super.key, required this.brand});

  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    final controller = BrandController.instance;

    return Scaffold(
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          brand.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: Column(
            children: [
              //Brand Details
              UniBrandCard(brand: brand, showBorder: true),
              const SizedBox(height: UniSizes.spaceBtwSection),

              //display specific products to brand
              FutureBuilder(
                future: controller.getBrandProducts(brandId: brand.id),
                builder: (context, snapshot) {
                  //handle future builder loading
                  const loader = UniVerticalProductShimmer();
                  final cloudWidgetController =
                      UnicloudHelperFuctions.checkingMultipleRecordState(
                        snapshot: snapshot,
                        loader: loader,
                      );
                  if (cloudWidgetController != null) {
                    return cloudWidgetController;
                  }

                  //Recieve the data
                  final brandProducts = snapshot.data!;
                  return UniSortableProducts(products: brandProducts);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
