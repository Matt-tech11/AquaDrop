import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniCouponTextField extends StatelessWidget {
  const UniCouponTextField({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return UniRoundedContainer(
      showBorder: true,
      backgroundColor: isDark ? UniColors.dark : UniColors.white,
      padding: const EdgeInsets.only(
        top: UniSizes.sm,
        bottom: UniSizes.sm,
        right: UniSizes.sm,
        left: UniSizes.md,
      ),
      child: Row(
        children: [
          //Textfield
          Flexible(
            child: TextFormField(
              decoration: const InputDecoration(
                hintText: "Have a promo code? Enter here",
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                border: InputBorder.none,
              ),
            ),
          ),

          //Button
          SizedBox(
            width: 80,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                foregroundColor: isDark
                    ? UniColors.white.withOpacity(0.5)
                    : UniColors.dark.withOpacity(0.5),
                backgroundColor: UniColors.grey.withOpacity(0.2),
                side: BorderSide(color: UniColors.grey.withOpacity(0.1)),
              ),
              child: const Text("Apply"),
            ),
          ),
        ],
      ),
    );
  }
}
