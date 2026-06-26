import 'package:aqua_drop/features/shop/models/payment/payment_model.dart';
import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class PaymentReceiptWidget extends StatelessWidget {
  const PaymentReceiptWidget({super.key, required this.payment});

  final PaymentModel payment;

  @override
  Widget build(BuildContext context) {
    return UniRoundedContainer(
      showBorder: true,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Reference ID: ${payment.referenceId}",
              style: Theme.of(context).textTheme.labelMedium,
            ),
            SizedBox(height: UniSizes.sm),
            Text(
              "Amount: Ghc ${payment.amount}",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: UniSizes.sm),
            Text(
              "Status: ${payment.status}",
              style: Theme.of(context).textTheme.bodyMedium!.apply(
                color: payment.status!.toLowerCase() == "success"
                    ? Colors.green
                    : UniColors.error,
              ),
            ),
            SizedBox(height: UniSizes.sm),
            Text(
              "Paid At: ${HelperFunctions.getFormattedDate(payment.paidAt!.toDate())}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
