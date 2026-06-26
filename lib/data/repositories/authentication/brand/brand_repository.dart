import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/models/brand/brand_model.dart';
import 'package:aqua_drop/utils/exceptions/custom_exceptions.dart';

class BrandRepository extends GetxController {
  static BrandRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  Future<List<BrandModel>> getAllBrands() async {
    try {
      final brands = await _db.collection("Brands").get();

      return brands.docs
          .map((document) => BrandModel.fromSnapshot(document))
          .toList();
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UniFormatException();
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }

  Future<List<BrandModel>> getBrandsForCategory(String categoryId) async {
    try {
      final snapshot = await _db
          .collection("BrandCategory")
          .where("CategoryId", isEqualTo: categoryId)
          .get();

      //Extracting brandId from the categoryId they are attached to
      List<String> brandIds = snapshot.docs
          .map((document) => document["BrandId"] as String)
          .toList();

      //Now get all the brands using the brandIds Extracted
      //Extracting only two brands
      final brandQuery = await _db
          .collection("Brands")
          .where(FieldPath.documentId, whereIn: brandIds)
          .limit(2)
          .get();

      //Extract brands from db
      List<BrandModel> brands = brandQuery.docs
          .map((brand) => BrandModel.fromSnapshot(brand))
          .toList();

      return brands;
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UniFormatException();
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }
}
