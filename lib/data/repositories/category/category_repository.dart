import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/data/services/firebase_storage_service.dart';
import 'package:aqua_drop/features/shop/models/category/category_model.dart';
import 'package:aqua_drop/utils/exceptions/custom_exceptions.dart';

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  //get all categories
  Future<List<CategoryModel>> getAllCategories() async {
    try {
      final snapshot = await _db.collection("Categories").get();
      final list = snapshot.docs
          .map((document) => CategoryModel.fromSnapShot(document))
          .toList();
      return list;
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again";
    }
  }

  //Get sub get
  Future<List<CategoryModel>> getSubCategories(String categoryId) async {
    try {
      final snapshot = await _db
          .collection("Categories")
          .where("ParentId", isEqualTo: categoryId)
          .get();

      return snapshot.docs
          .map((category) => CategoryModel.fromSnapShot(category))
          .toList();
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again";
    }
  }

  //Upload Categories to the Cloud Firebase
  Future<void> uploadDummyData(List<CategoryModel> categories) async {
    try {
      //upload all categories along with their images
      final storage = Get.put(UniFirebaseStorageService());

      //loop through
      for (var category in categories) {
        //get imageData link from local assets
        final file = await storage.getImageDataFromAssets(category.image);

        //upload image and Get its url
        final url = await storage.uploadImageData(
          "Categories",
          file,
          category.name,
        );

        //Assign url to category
        category.image = url;

        // Store category in firestore
        await _db
            .collection("Categories")
            .doc(category.id)
            .set(category.toJson());
      }
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again";
    }
  }
}
