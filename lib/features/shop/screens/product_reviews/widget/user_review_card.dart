import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/common/widgets/products/rating/rating_indicator.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UserReviewCard extends StatelessWidget {
  const UserReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    return Column(
      children: [
        //Review Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundImage: AssetImage(UniImages.user)),
                const SizedBox(width: UniSizes.spaceBtwItems),
                Text(
                  "springDeveloper",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
        ),

        //Review
        Row(
          children: [
            const UniRatingBarIndicator(rating: 4, color: UniColors.primary),
            const SizedBox(width: UniSizes.spaceBtwItems),
            Text("01 Nov, 2023", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: UniSizes.spaceBtwItems),
        const ReadMoreText(
          "nksahcdbcasc kj.sncjkflcsajfcn kjfnvjknfsvlasfn kjbvjkfbclkjfsc fbvkjfbckf,fvbfsbckjfskfs,cbkfsbck",
          trimLines: 3,
          trimMode: TrimMode.Line,
          trimExpandedText: "show less",
          trimCollapsedText: "show more",
          moreStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: UniColors.primary,
          ),
          lessStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: UniColors.primary,
          ),
        ),
        const SizedBox(height: UniSizes.spaceBtwItems),

        //Company Review
        UniRoundedContainer(
          backgroundColor: isDark ? UniColors.darkerGrey : UniColors.grey,
          child: Padding(
            padding: const EdgeInsets.all(UniSizes.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Store name",
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      "02 Nov, 2023",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                //The reply
                const SizedBox(height: UniSizes.spaceBtwItems),
                const ReadMoreText(
                  "nksahcdbcasc kj.sncjkflcsajfcn kjfnvjknfsvlasfn kjbvjkfbclkjfsc fbvkjfbckf,fvbfsbckjfskfs,cbkfsbck",
                  trimLines: 2,
                  trimMode: TrimMode.Line,
                  trimExpandedText: "show less",
                  trimCollapsedText: "show more",
                  moreStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: UniColors.primary,
                  ),
                  lessStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: UniColors.primary,
                  ),
                ),
                const SizedBox(height: UniSizes.spaceBtwItems),
              ],
            ),
          ),
        ),
        const SizedBox(height: UniSizes.spaceBtwSection),
      ],
    );
  }
}
