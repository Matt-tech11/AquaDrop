import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/brand/brand_card.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/common/widgets/shimmers/shimmer.dart';
import 'package:aqua_drop/features/shop/models/brand/brand_model.dart';
import 'package:aqua_drop/features/shop/screens/brand/widget/brand_products.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class BrandShowCaseContainer extends StatelessWidget {
  const BrandShowCaseContainer({
    super.key,
    required this.images,
    required this.brand,
  });

  final BrandModel brand;
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(() => BrandProducts(brand: brand)),
      child: UniRoundedContainer(
        showBorder: true,
        borderColor: UniColors.darkGrey,
        backgroundColor: Colors.transparent,
        padding: const EdgeInsets.all(UniSizes.md),
        margin: const EdgeInsets.only(bottom: UniSizes.spaceBtwItems),
        child: Column(
          children: [
            //Brand
            UniBrandCard(brand: brand, showBorder: false),
            const SizedBox(height: UniSizes.spaceBtwItems),

            //Brand Top 3 products
            Row(
              children: images
                  .map((image) => brandTopProductImageWidget(image, context))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

Widget brandTopProductImageWidget(String image, context) {
  return Expanded(
    child: UniRoundedContainer(
      height: 100,
      margin: const EdgeInsets.only(right: UniSizes.sm),
      padding: const EdgeInsets.all(UniSizes.sm),
      backgroundColor: HelperFunctions.isDarkMode(context)
          ? UniColors.darkerGrey
          : UniColors.light,
      child: CachedNetworkImage(
        imageUrl: image,
        fit: BoxFit.contain,
        progressIndicatorBuilder: (context, url, downloadProgress) =>
            const UniShimmerEffect(width: 100, height: 100),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
    ),
  );
}
