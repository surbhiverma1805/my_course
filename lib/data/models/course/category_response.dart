// To parse this JSON data, do
//
//     final categoryResponse = categoryResponseFromJson(jsonString);

import 'dart:convert';

CategoryResponse categoryResponseFromJson(String str) =>
    CategoryResponse.fromJson(json.decode(str));

String categoryResponseToJson(CategoryResponse data) =>
    json.encode(data.toJson());

class CategoryResponse {
  final int? code;
  final String? message;
  final List<CategoryData>? data;

  CategoryResponse({this.code, this.message, this.data});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      CategoryResponse(
        code: json["code"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<CategoryData>.from(json["data"]!.map((x) => CategoryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "code": code,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class CategoryData {
  final String? id;
  final String? name;

  CategoryData({this.id, this.name});

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      CategoryData(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
