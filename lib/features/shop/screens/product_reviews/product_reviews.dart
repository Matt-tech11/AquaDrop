import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/products/rating/rating_indicator.dart';
import 'package:aqua_drop/features/shop/screens/product_reviews/widget/overall_product_rating.dart';
import 'package:aqua_drop/features/shop/screens/product_reviews/widget/user_review_card.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UniAppBar(
        title: Text(
          "Reviews & Ratings",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UniSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Discription
            const Text(
              "kjbsdkjvashvbfbi rliugrauighlaiurgheiurhgieru riulgbriughirauhgirg tiugbuighurhgioutg uigbrgiheriughriug rigbgrihu",
            ),
            const SizedBox(height: UniSizes.spaceBtwItems),

            //Overall Product Ratings
            const UniOverallProductRating(),
            const UniRatingBarIndicator(rating: 3.5),
            Text("12, 611", style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: UniSizes.spaceBtwItems),

            //User Reviews List
            const UserReviewCard(),
          ],
        ),
      ),
    );
  }
}
