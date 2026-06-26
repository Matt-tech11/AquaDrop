import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/features/personalization/controllers/address_controller.dart';
import 'package:aqua_drop/features/personalization/screens/address/add_new_address.dart';
import 'package:aqua_drop/features/personalization/screens/address/widget/single_address.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/cloud_helper.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressController());
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddNewAddressScreen()),
        backgroundColor: UniColors.primary,
        child: const Icon(Iconsax.add, color: UniColors.white),
      ),
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          "Addresses",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          //
          child: Obx(
            () => FutureBuilder(
              //When ever there is change inside the refreshData the screen is updated.
              key: Key(controller.refreshData.value.toString()),
              future: controller.getAllUserAddresses(),
              builder: (context, snapshot) {
                //
                final cloudController =
                    UnicloudHelperFuctions.checkingMultipleRecordState(
                      snapshot: snapshot,
                    );
                if (cloudController != null) return cloudController;

                final addresses = snapshot.data!;

                return ListView.separated(
                  shrinkWrap: true,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: UniSizes.sm),
                  itemCount: addresses.length,
                  itemBuilder: (_, index) {
                    return UniSingleAddress(
                      address: addresses[index],
                      onTap: () => controller.chooseAddress(addresses[index]),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
