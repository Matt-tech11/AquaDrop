import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/exceptions/custom_exceptions.dart';

class ProductRepository extends GetxController {
  static ProductRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  ///**************************************************************/

  Future<List<ProductModel>> getProducts() async {
    try {
      final snapshot = await _db.collection("Products").get();
      return snapshot.docs
          .map((document) => ProductModel.fromSnapshot(document))
          .toList();
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }

  ///**************************************************************/

  //All products
  Future<List<ProductModel>> getAllFeaturedProducts() async {
    try {
      final snapshot = await _db
          .collection("Products")
          .where("IsFeatured", isEqualTo: true)
          .get();

      return snapshot.docs
          .map((document) => ProductModel.fromSnapshot(document))
          .toList();
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }

  ///**************************************************************/

  //fetch products by query
  Future<List<ProductModel>> fetchProductsByQuery(Query query) async {
    try {
      final querySnapshot = await query.get();
      final List<ProductModel> productList = querySnapshot.docs
          //Run a loop to receive the json data
          .map((doc) => ProductModel.fromQuerySnapshot(doc))
          .toList();
      return productList;
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }

  ///**************************************************************/

  //fetch products by brandId
  Future<List<ProductModel>> getProductsForBrand({
    required String brandId,
    int limit = -1,
  }) async {
    try {
      final querSnapshot = limit == -1
          ? await _db
                .collection("Products")
                .where("Brand.Id", isEqualTo: brandId)
                .get()
          : await _db
                .collection("Products")
                .where("Brand.Id", isEqualTo: brandId)
                .limit(limit)
                .get();

      final products = querSnapshot.docs
          .map((document) => ProductModel.fromSnapshot(document))
          .toList();

      return products;
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }

  ////**************************************************************/
  Future<List<ProductModel>> getProductsForCategory({
    required String categoryId,
    int limit = -1,
  }) async {
    try {
      final querSnapshot = limit == -1
          ? await _db
                .collection("ProductCategory")
                .where("CategoryId", isEqualTo: categoryId)
                .get()
          : await _db
                .collection("ProductCategory")
                .where("CategoryId", isEqualTo: categoryId)
                .limit(limit)
                .get();

      List<String> productIds = querSnapshot.docs
          .map((document) => document["ProductId"] as String)
          .toList();

      final productsQuery = await _db
          .collection("Products")
          .where(FieldPath.documentId, whereIn: productIds)
          .get();

      List<ProductModel> products = productsQuery.docs
          .map((documnet) => ProductModel.fromSnapshot(documnet))
          .toList();

      return products;
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }

  Future<List<ProductModel>> getFavouriteProducts(
    List<String> productIds,
  ) async {
    if (productIds.isEmpty) {
      return [];
    }
    try {
      final snapshot = await _db
          .collection("Products")
          .where(FieldPath.documentId, whereIn: productIds)
          .get();

      return snapshot.docs
          .map((product) => ProductModel.fromSnapshot(product))
          .toList();
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Something went wrong. Please try again : $e";
    }
  }

  Future<void> saveNewProduct(ProductModel product) async {
    try {
      await _db.collection("Products").doc().set(product.toJson());
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UniFormatException(code: "Invalid_format").message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Someting went wrong, Please try again";
    }
  }

  Future<void> updateProduct(ProductModel updatedProduct) async {
    try {
      await _db
          .collection("Products")
          .doc(updatedProduct.id)
          .update(updatedProduct.toJson());
    } on FirebaseException catch (e) {
      throw UniFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw UniFormatException(code: "Invalid_format").message;
    } on PlatformException catch (e) {
      throw UniPlatformException(e.code).message;
    } catch (e) {
      throw "Someting went wrong, Please try again";
    }
  }
}
