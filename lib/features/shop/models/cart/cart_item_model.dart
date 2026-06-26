import 'package:cloud_firestore/cloud_firestore.dart';

class CartItemModel {
  String productId;
  int quantity;
  String title;
  String? image;
  String? brandName;
  double price;
  String variationId;
  Map<String, String>? selectedVariation;

  CartItemModel({
    required this.productId,
    required this.quantity,
    this.variationId = "",
    this.title = "",
    this.image,
    this.brandName,
    this.price = 0.0,
    this.selectedVariation,
  });

  static CartItemModel empty() => CartItemModel(
        productId: "",
        quantity: 0,
      );

  Map<String, dynamic> toJson() {
    return {
      "ProductId": productId,
      "Title": title,
      "Price": price,
      "Image": image,
      "Quantity": quantity,
      "VariationId": variationId,
      "BrandName": brandName,
      "SelectedVariation": selectedVariation,
    };
  }

  factory CartItemModel.fromJson(Map<String, dynamic> document) {
    final data = document;
    if (data.isNotEmpty) {
      return CartItemModel(
        productId: data["ProductId"] ?? "",
        variationId: data["VariationId"] ?? "",
        quantity: data["Quantity"] ?? 0,
        title: data["Title"] ?? "",
        image: data["Image"] ?? "",
        brandName: data["BrandName"] ?? "",
        price: data["Price"] != null ? (data["Price"]).toDouble() : 0.0,
        selectedVariation: data["SelectedVariation"] != null
            ? Map<String, String>.from(data["SelectedVariation"])
            : null,
      );
    }
    return CartItemModel.empty();
  }

  factory CartItemModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return CartItemModel(
        productId: data["ProductId"] ?? "",
        variationId: data["VariationId"] ?? "",
        quantity: data["Quantity"] ?? 0,
        title: data["Title"] ?? "",
        image: data["Image"] ?? "",
        brandName: data["BrandName"] ?? "",
        price: (data["Price"] ?? 0.0).toDouble(),
        selectedVariation: Map<String, String>.from(data["SelectedVariation"]),
      );
    }
    return CartItemModel.empty();
  }
}
