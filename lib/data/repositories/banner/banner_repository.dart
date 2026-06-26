import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/models/banner/banner_model.dart';
import 'package:aqua_drop/utils/exceptions/custom_exceptions.dart';

class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();

  //Var
  final _db = FirebaseFirestore.instance;

  //Get all  order related to current User
  Future<List<BannerModel>> fetchBanner() async {
    try {
      final snapshot = await _db
          .collection("Banner")
          .where("Active", isEqualTo: true)
          .get();
      return snapshot.docs
          .map((document) => BannerModel.fromSnapshot(document))
          .toList();
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again";
    }
  }

  //Upload Banners to the Cloud Firbase
}
