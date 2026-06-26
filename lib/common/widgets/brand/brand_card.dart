import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/common/widgets/images/circular_image.dart';
import 'package:aqua_drop/common/widgets/text/brand_title_text_with_verifiied_icon.dart';
import 'package:aqua_drop/features/shop/models/brand/brand_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniBrandCard extends StatelessWidget {
  const UniBrandCard({
    super.key,
    this.onTap,
    this.showBorder = true,
    required this.brand,
  });

  final BrandModel brand;

  final void Function()? onTap;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      //Container Design
      child: UniRoundedContainer(
        padding: const EdgeInsets.all(UniSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        child: Row(
          children: [
            //Icon
            Flexible(
              child: UniCircularImage(
                isNetworkImage: true,
                imageUrl: brand.image,
                backgroundColor: Colors.transparent,
                overlayColor: HelperFunctions.isDarkMode(context)
                    ? UniColors.white
                    : UniColors.black,
              ),
            ),
            const SizedBox(width: UniSizes.spaceBtwItems / 2),

            //Text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BrandTitleWithVerifiedIcon(
                    title: brand.name,
                    brandTextSize: TextSizes.small,
                  ),
                  Text(
                    "${brand.productsCount ?? 0} products",
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelLarge,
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
