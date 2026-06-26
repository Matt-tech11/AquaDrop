import 'package:cloud_firestore/cloud_firestore.dart';

class ProductCategoryModel {
  String productId;
  String categoryId;

  ProductCategoryModel({
    required this.productId,
    required this.categoryId,
  });

  static ProductCategoryModel empty() =>
      ProductCategoryModel(productId: "", categoryId: "");

  Map<String, dynamic> toJson() {
    return {
      "ProductId": productId,
      "CategoryId": categoryId,
    };
  }

  factory ProductCategoryModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return ProductCategoryModel(
        productId: data["ProductId"] ?? "",
        categoryId: data["CategoryId"] ?? "",
      );
    }
    return ProductCategoryModel.empty();
  }
}
