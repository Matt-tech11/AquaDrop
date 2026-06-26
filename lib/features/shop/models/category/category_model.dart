import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {
  final String id;
  String parentId;
  String image;
  final String name;
  final bool isFeatured;

  CategoryModel({
    required this.id,
    this.parentId = "",
    required this.image,
    required this.name,
    required this.isFeatured,
  });

  static CategoryModel empty() =>
      CategoryModel(id: "", image: "", name: "", isFeatured: false);

  Map<String, dynamic> toJson() {
    return {
      "Name": name,
      "Image": image,
      "ParentId": parentId,
      "IsFeatured": isFeatured,
    };
  }

  factory CategoryModel.fromSnapShot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return CategoryModel(
        id: document.id,
        name: data["Name"] ?? "",
        image: data["Image"] ?? "",
        parentId: data["ParentId"] ?? "",
        isFeatured: data["IsFeatured"] ?? false,
      );
    }
    return CategoryModel.empty();
  }
}
