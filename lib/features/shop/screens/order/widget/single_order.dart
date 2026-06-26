import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/features/shop/models/order/order_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniSingleOrder extends StatelessWidget {
  const UniSingleOrder({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    return UniRoundedContainer(
      showBorder: true,
      padding: const EdgeInsets.all(UniSizes.md),
      backgroundColor: isDark ? UniColors.dark : UniColors.light,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //Row 1
          Row(
            children: [
              // icon
              const Icon(Iconsax.truck_fast, weight: 45),
              const SizedBox(width: UniSizes.spaceBtwItems / 2),

              //status & date
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.orderStatusText,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge!.apply(
                        color: UniColors.primary,
                        fontWeightDelta: 1,
                      ),
                    ),
                    Text(
                      order.formattedOrderDate,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),

              //Icon
              IconButton(
                onPressed: () {},
                icon: const Icon(Iconsax.arrow_right_34, size: UniSizes.iconSm),
              ),
            ],
          ),

          const SizedBox(height: UniSizes.spaceBtwItems / 2),

          //Row 2
          Row(
            children: [
              //inner row 1
              Expanded(
                child: Row(
                  children: [
                    ///icon
                    const Icon(Iconsax.tag, weight: 45),
                    const SizedBox(width: UniSizes.spaceBtwItems / 2),

                    //Oredr & Id
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Order",
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          Text(
                            order.id,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              //inner row 2
              Expanded(
                child: Row(
                  children: [
                    ///icon
                    const Icon(Iconsax.calendar, weight: 45),
                    const SizedBox(width: UniSizes.spaceBtwItems / 2),

                    //Oredr & Id
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Delivery Date",
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          Text(
                            order.formattedDelievryDate,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
