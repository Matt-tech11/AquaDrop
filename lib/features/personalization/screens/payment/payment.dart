import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/features/shop/controllers/payment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/loaders/animation_loader.dart';
import 'package:aqua_drop/features/personalization/screens/payment/widget/payment_receipt.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentController());

    Future.delayed(Duration.zero, () {
      controller.fetchUserPaymentHistory();
    });
    return Scaffold(
      appBar: UniAppBar(
        title: Text(
          "My Payments",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        showBackArrow: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final payments = controller.paymentReceipts;

        if (payments.isEmpty) {
          return UniAnimationLoaderWidget(
            text: "Whoops! No transaction history...",
            animation: UniImages.emptyWishlist,
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          itemCount: payments.length,
          separatorBuilder: (_, __) =>
              const SizedBox(height: UniSizes.spaceBtwItems),
          itemBuilder: (context, index) {
            final payment = payments[index];

            return PaymentReceiptWidget(payment: payment);
          },
        );
      }),
    );
  }
}
