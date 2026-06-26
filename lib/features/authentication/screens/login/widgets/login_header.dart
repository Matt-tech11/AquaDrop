import 'package:aqua_drop/common/widgets/images/rounded_image.dart';
import 'package:flutter/material.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UniRoundedImage(
          height: 150,
          imageUrl: "assets/images/app_logo.png",
          width: 200,
          fit: BoxFit.fitWidth,
          applyImageRadius: true,
        ),
        const SizedBox(height: UniSizes.sm),
        Text(
          UniTexts.loginTitle,
          style: Theme.of(context).textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: UniSizes.sm),
        Text(
          UniTexts.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
