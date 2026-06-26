import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:iconsax/iconsax.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.title,
    required this.subTitle,
  });

  final String title, subTitle;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(UniSizes.defaultSpace),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.apply(color: UniColors.primary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: UniSizes.spaceBtwInputFields),
            Text(
              subTitle,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: UniSizes.spaceBtwSection),
            InfoCard(
              icon: Iconsax.location,
              title: "Choose your location & Quantity",
              subtitle:
                  "Select your delivery address and choose from 10L, 20L, 50L, 100L water containers",
            ),
            const SizedBox(height: UniSizes.spaceBtwInputFields),
            InfoCard(
              icon: Iconsax.card,
              title: "Secure Payment",
              subtitle:
                  "Pay with credit card, mobile money, or cash on delivery",
            ),
            const SizedBox(height: UniSizes.spaceBtwInputFields),
            InfoCard(
              icon: Iconsax.truck_fast,
              title: "Fast Delivery",
              subtitle: "Get your order delivered in less than 30 minutes",
            ),
            const SizedBox(height: UniSizes.spaceBtwInputFields),
            InfoCard(
              icon: Iconsax.star,
              title: "Top Quality",
              subtitle: "We ensure clean and safe drinking water",
            ),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return UniRoundedContainer(
      backgroundColor: Colors.transparent,
      width: double.infinity,
      padding: EdgeInsets.all(UniSizes.defaultSpace),
      showBorder: true,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: UniSizes.iconMd, color: UniColors.primary),
          const SizedBox(height: UniSizes.spaceBtwItems),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.apply(color: UniColors.primary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: UniSizes.spaceBtwItems),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
