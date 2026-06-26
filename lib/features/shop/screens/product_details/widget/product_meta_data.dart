import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/common/widgets/text/product_price_text.dart';
import 'package:aqua_drop/common/widgets/text/product_title_text.dart';
import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class ProductMetaData extends StatelessWidget {
  const ProductMetaData({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final salePercentage = controller.calculateSalePercentage(
      product.price,
      product.salePrice,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Price $ Sales
        Row(
          children: [
            //Sale tag
            UniRoundedContainer(
              radius: UniSizes.sm,
              backgroundColor: UniColors.secondary.withOpacity(0.8),
              padding: const EdgeInsets.symmetric(
                horizontal: UniSizes.sm,
                vertical: UniSizes.xs,
              ),
              child: Text(
                "$salePercentage%",
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.apply(color: UniColors.black),
              ),
            ),
            const SizedBox(width: UniSizes.spaceBtwItems),

            //Price
            if (product.productType == ProductType.single.toString() &&
                product.salePrice > 0)
              Text(
                "GHc${product.price.toStringAsFixed(2)}",
                style: Theme.of(context).textTheme.labelSmall!.apply(
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            if (product.productType == ProductType.single.toString() &&
                product.salePrice > 0)
              const SizedBox(width: UniSizes.spaceBtwItems),
            UniProductPriceText(
              price: controller.getProductPrice(product),
              isLarge: true,
            ),
          ],
        ),
        const SizedBox(height: UniSizes.spaceBtwItems / 1.5),

        //Title
        UniProductTitleText(title: product.title),
        const SizedBox(height: UniSizes.spaceBtwItems / 1.5),

        //Stock Status
        Row(
          children: [
            //For stocks don't forget
            const UniProductTitleText(title: "Status:"),
            const SizedBox(width: UniSizes.spaceBtwItems / 2),
            Text(
              controller.getProductStockStatus(product.stock),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: UniSizes.spaceBtwItems / 1.5),

      ],
    );
  }
}
