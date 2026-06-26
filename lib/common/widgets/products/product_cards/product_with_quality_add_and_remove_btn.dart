import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/icons/circular_icons.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniProductQualityWithAddAndRemoveButton extends StatelessWidget {
  const UniProductQualityWithAddAndRemoveButton({
    super.key,
    required this.quantity,
    this.add,
    this.remove,
  });

  final int quantity;
  final VoidCallback? add, remove;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        UniCircularIcon(
          icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: UniSizes.md,
          color: HelperFunctions.isDarkMode(context)
              ? UniColors.white
              : UniColors.black,
          backgroundColor: HelperFunctions.isDarkMode(context)
              ? UniColors.darkerGrey
              : UniColors.light,
          onPressed: remove,
        ),
        const SizedBox(width: UniSizes.spaceBtwItems),
        Text(
          quantity.toString(),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(width: UniSizes.spaceBtwItems),
        UniCircularIcon(
          icon: Iconsax.add,
          width: 32,
          height: 32,
          size: UniSizes.md,
          color: UniColors.white,
          backgroundColor: UniColors.primary,
          onPressed: add,
        ),
      ],
    );
  }
}
