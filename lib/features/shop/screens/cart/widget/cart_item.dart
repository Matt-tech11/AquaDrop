import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/images/rounded_image.dart';
import 'package:aqua_drop/common/widgets/text/brand_title_text_with_verifiied_icon.dart';
import 'package:aqua_drop/common/widgets/text/product_title_text.dart';
import 'package:aqua_drop/features/shop/models/cart/cart_item_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniCartIem extends StatelessWidget {
  const UniCartIem({super.key, required this.cartItem});

  final CartItemModel cartItem;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      children: [
        //image
        UniRoundedImage(
          imageUrl: cartItem.image ?? "",
          isNetworkImage: false,
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(UniSizes.sm),
          backgroundColor: isDark ? UniColors.darkerGrey : UniColors.light,
        ),
        const SizedBox(width: UniSizes.spaceBtwItems),

        //title, price $ Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BrandTitleWithVerifiedIcon(
                title: cartItem.brandName ?? "",
                brandTextSize: TextSizes.small,
              ),
              const SizedBox(height: UniSizes.sm / 2),
              Flexible(
                child: UniProductTitleText(
                  title: cartItem.title,
                  isSmallSize: false,
                  maxLines: 1,
                ),
              ),

              //Attribute
              Text.rich(
                TextSpan(
                  children: (cartItem.selectedVariation ?? {}).entries
                      .map(
                        (e) => TextSpan(
                          children: [
                            TextSpan(
                              text: " ${e.key} ",
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            TextSpan(
                              text: "${e.value} ",
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
