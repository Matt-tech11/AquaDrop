import 'package:cloud_firestore/cloud_firestore.dart';

class ProductAttributeModel {
  String? name;
  final List<String>? values;

  ProductAttributeModel({this.name, this.values});

  Map<String, dynamic> toJson() {
    return {
      "Name": name,
      "Values": values,
    };
  }

   factory ProductAttributeModel.fromJson(
     Map<String, dynamic> document) {
    final data = document;
    if (data.isNotEmpty) {
      return ProductAttributeModel(
        name: data["Name"] ?? "",
        values: List<String>.from(data["Values"] ?? []),
      );
    }
    return ProductAttributeModel();
  }

  factory ProductAttributeModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return ProductAttributeModel(
        name: data["Name"] ?? "",
        values: List<String>.from(data["Values"] ?? []),
      );
    }
    return ProductAttributeModel();
  }
}
