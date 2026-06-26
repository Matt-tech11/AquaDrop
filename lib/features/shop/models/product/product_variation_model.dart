import 'package:cloud_firestore/cloud_firestore.dart';

class ProductVariationModel {
  final String id;
  String sku;
  String image;
  String? description;
  double price;
  double salePrice;
  int stock;
  Map<String, String> attributeValues;

  ProductVariationModel({
    required this.id,
    this.sku = "",
    this.image = "",
    this.description = "",
    this.price = 0.0,
    this.salePrice = 0.0,
    this.stock = 0,
    required this.attributeValues,
  });

  static ProductVariationModel empty() =>
      ProductVariationModel(id: "", attributeValues: {});

  Map<String, dynamic> toJson() {
    return {
      "Id": id,
      "Image": image,
      "Description": description,
      "Price": price,
      "SalePrice": salePrice,
      "Stock": stock,
      "SKU": sku,
      "AttributeValues": attributeValues,
    };
  }

  factory ProductVariationModel.fromJson(Map<String, dynamic> document) {
    final data = document;
    if (data.isNotEmpty) {
      return ProductVariationModel(
        id: data["Id"],
        sku: data["SKU"] ?? "",
        image: data["Image"] ?? "",
        description: data["Description"] ?? "",
        price: data["Price"]?.toDouble() ?? 0.0,
        salePrice: data["SalePrice"]?.toDouble() ?? 0.0,
        stock: data["Stock"] ?? 0,
        attributeValues: Map<String, String>.from(data["AttributeValues"]),
      );
    }
    return ProductVariationModel.empty();
  }

  factory ProductVariationModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return ProductVariationModel(
        id: document.id,
        sku: data["SKU"] ?? "",
        image: data["Image"] ?? "",
        description: data["Description"] ?? "",
        price: data["Price"]?.toDouble() ?? 0.0,
        salePrice: data["SalePrice"]?.toDouble() ?? 0.0,
        stock: data["Stock"] ?? 0,
        attributeValues: Map<String, String>.from(data["AttributeValues"]),
      );
    }
    return ProductVariationModel.empty();
  }
}
