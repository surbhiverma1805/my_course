// To parse this JSON data, do
//
//     final addCoursesResponse = addCoursesResponseFromJson(jsonString);

import 'dart:convert';

import 'package:my_course/data/models/course/course_response.dart';

AddCoursesResponse addCoursesResponseFromJson(String str) =>
    AddCoursesResponse.fromJson(json.decode(str));

String addCoursesResponseToJson(AddCoursesResponse data) =>
    json.encode(data.toJson());

class AddCoursesResponse {
  final int? code;
  final String? message;
  final CourseData? data;

  AddCoursesResponse({this.code, this.message, this.data});

  factory AddCoursesResponse.fromJson(Map<String, dynamic> json) =>
      AddCoursesResponse(
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? null : CourseData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "code": code,
    "message": message,
    "data": data?.toJson(),
  };
}
