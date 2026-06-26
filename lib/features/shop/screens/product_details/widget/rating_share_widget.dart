import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class RatingAndShareSection extends StatelessWidget {
  const RatingAndShareSection({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        //Rating
        Row(
          children: [
            const Icon(Iconsax.star5, color: Colors.amber, size: 24),
            const SizedBox(width: UniSizes.spaceBtwItems / 2),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '5.0 ',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const TextSpan(text: '(199)'),
                ],
              ),
            ),
          ],
        ),

        //Share Btn
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.share, size: UniSizes.iconMd),
        ),
      ],
    );
  }
}
