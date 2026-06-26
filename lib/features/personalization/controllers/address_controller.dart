import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/loaders/circular_loader.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/data/repositories/address/address_repository.dart';
import 'package:aqua_drop/features/personalization/models/address_model.dart';
import 'package:aqua_drop/features/personalization/screens/address/add_new_address.dart';
import 'package:aqua_drop/features/personalization/screens/address/widget/single_address.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/cloud_helper.dart';
import 'package:aqua_drop/utils/helpers/network_manager.dart';
import 'package:aqua_drop/utils/popups/fullscreen_loader.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class AddressController extends GetxController {
  static AddressController get instance => Get.find();
  final addressRepository = Get.put(AddressRepository());

  //stores selected address
  final Rx<AddressModel> selectedAddress = AddressModel.empty().obs;
  RxBool refreshData = true.obs;

  //form vars
  final name = TextEditingController();
  final phoneNumber = TextEditingController();
  final street = TextEditingController();
  final city = TextEditingController();
  final region = TextEditingController();
  GlobalKey<FormState> addressFormKey = GlobalKey<FormState>();

  //add new address
  Future addNewAddress() async {
    try {
      //start loading
      UniFullScreenLoader.openLoadingDialog(
        "Saving Address...",
        UniImages.waterLoader,
      );

      //check internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //form validation
      if (!addressFormKey.currentState!.validate()) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //pass to model
      final address = AddressModel(
        id: "",
        name: name.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        street: street.text.trim(),
        city: city.text.trim(),
        region: region.text.trim(),
      );

      //save in firestore
      final id = await addressRepository.addAddress(address);

      //update selected Address status
      address.id = id;
      await chooseAddress(address);

      //stop loading
      UniFullScreenLoader.stopLoading();

      //succes message
      UniLoaders.successSnackBar(
        title: "Great Job!",
        message: "You added a new address.",
      );

      //Refresh Address Data
      refreshData.toggle();

      //Clear form
      resetFormFields();

      //Redirect
      Navigator.of(Get.context!).pop();
    } catch (e) {
      UniFullScreenLoader.stopLoading();
      UniLoaders.errorSnackBar(
        title: "Address not found",
        message: e.toString(),
      );
    }
  }

  ///fetch all user specific addresses
  Future<List<AddressModel>> getAllUserAddresses() async {
    try {
      final addresses = await addressRepository.fetchUserAddresses();
      //checks which address is choosen by user
      selectedAddress.value = addresses.firstWhere(
        (address) => address.selectedAddress,
        orElse: () => AddressModel.empty(),
      );
      return addresses;
    } catch (e) {
      UniLoaders.errorSnackBar(
        title: "Address not found",
        message: e.toString(),
      );
      return [];
    }
  }

  Future chooseAddress(AddressModel newChoosenAddress) async {
    try {
      Get.defaultDialog(
        title: "",
        onWillPop: () async {
          return false;
        },
        barrierDismissible: false,
        backgroundColor: Colors.transparent,
        content: const UniCircularLoader(),
      );

      //clear the "selected" field for old address
      if (selectedAddress.value.id!.isNotEmpty) {
        await addressRepository.updateSelectedAddress(
          selectedAddress.value.id!,
          false,
        );
      }

      //Assign selected address
      newChoosenAddress.selectedAddress = true;
      selectedAddress.value = newChoosenAddress;

      //set the "selected field to true for the newly choosen address"
      await addressRepository.updateSelectedAddress(
        selectedAddress.value.id!,
        true,
      );

      //Close loader
    } catch (e) {
      UniLoaders.errorSnackBar(
        title: "Address not Selected",
        message: e.toString(),
      );
    } finally {
      Get.back();
    }
  }

  void resetFormFields() {
    name.clear();
    phoneNumber.clear();
    street.clear();
    city.clear();
    region.clear();
    addressFormKey.currentState?.reset();
  }

  //Select Address Pop up
  Future<dynamic> selectNewAddressPopup(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      builder: (_) => Container(
        padding: const EdgeInsets.all(UniSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const UniSectionHeading(
              title: "Select Address",
              showActionButton: false,
            ),
            const SizedBox(height: UniSizes.md),
            Expanded(
              flex: 8,
              child: FutureBuilder(
                future: getAllUserAddresses(),
                builder: (_, snapshot) {
                  final cloudController =
                      UnicloudHelperFuctions.checkingMultipleRecordState(
                        snapshot: snapshot,
                      );

                  if (cloudController != null) return cloudController;
                  final addresses = snapshot.data!;

                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: snapshot.data!.length,
                    itemBuilder: (_, index) => UniSingleAddress(
                      address: addresses[index],
                      onTap: () async {
                        await chooseAddress(addresses[index]);
                        Get.back();
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: UniSizes.defaultSpace * 2),
            Expanded(
              flex: 2,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(() => const AddNewAddressScreen()),
                  child: const Text("Add new address"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
