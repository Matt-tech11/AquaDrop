import 'package:cloud_firestore/cloud_firestore.dart';

class BrandModel {
  String id;
  String image;
  String name;
  int? productsCount;
  bool? isFeatured;

  BrandModel({
    required this.id,
    required this.image,
    required this.name,
    this.productsCount,
    this.isFeatured,
  });

  static BrandModel empty() => BrandModel(id: "", image: "", name: "");

  Map<String, dynamic> toJson() {
    return {
      "Id": id,
      "Image": image,
      "Name": name,
      "ProductsCount": productsCount,
      "IsFeatured": isFeatured
    };
  }

  factory BrandModel.fromJson(Map<String, dynamic> document) {
    final data = document;
    if (data.isNotEmpty) {
      return BrandModel(
          id: data["Id"],
          image: data["Image"] ?? "",
          name: data["Name"] ?? "",
          productsCount: int.parse((data["ProductsCount"] ?? 0).toString()),
          isFeatured: data["IsFeatured"] ?? false);
    }
    return BrandModel.empty();
  }

  factory BrandModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return BrandModel(
        id: document.id,
        image: data["Image"] ?? "",
        name: data["Name"] ?? "",
        productsCount: data["ProductsCount"] ?? 0,
        isFeatured: data["IsFeatured"] ?? false,
      );
    }
    return BrandModel.empty();
  }
}
