// To parse this JSON data, do
//
//     final coursesResponse = coursesResponseFromJson(jsonString);

import 'dart:convert';

CoursesResponse coursesResponseFromJson(String str) =>
    CoursesResponse.fromJson(json.decode(str));

String coursesResponseToJson(CoursesResponse data) =>
    json.encode(data.toJson());

class CoursesResponse {
  final int? code;
  final String? message;
  final List<CourseData>? data;

  CoursesResponse({this.code, this.message, this.data});

  factory CoursesResponse.fromJson(Map<String, dynamic> json) =>
      CoursesResponse(
        code: json["code"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<CourseData>.from(
                json["data"]!.map((x) => CourseData.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "code": code,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class CourseData {
  final String? id;
  final String? title;
  final String? description;
  final String? categoryName;
  final String? categoryId;
  final int? lessons;
  final int? score;

  CourseData({
    this.id,
    this.title,
    this.description,
    this.categoryName,
    this.categoryId,
    this.lessons,
    this.score,
  });

  factory CourseData.fromJson(Map<String, dynamic> json) => CourseData(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    categoryName: json["category_name"],
    categoryId: json["category_id"],
    lessons: json["lessons"],
    score: json["score"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "category_name": categoryName,
    "category_id": categoryId,
    "lessons": lessons,
    "score": score,
  };
}
