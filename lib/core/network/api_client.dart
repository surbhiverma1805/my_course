import 'dart:convert';

import 'package:my_course/core/errors/exception_handling.dart';
import 'package:my_course/exports/exports.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  static final ApiClient _apiClient = ApiClient._internal();

  factory ApiClient() {
    return _apiClient;
  }

  ApiClient._internal();

  Future<dynamic> deleteMethod({
    required String url,
    Map<String, String>? header,
    String? queryParamValue,
  }) async {
    final uri = Uri.parse("$url/$queryParamValue");
    debugPrint("url ----- $uri");
    debugPrint("header ----- $header ${ApiConstants.headers}");
    final response = await http.delete(
      uri,
      headers: header ?? ApiConstants.headers,
    );
    debugPrint("get method resp statusCode ${response.statusCode}");
    debugPrint("get method reasonPhrase $url --> ${response.body}");
    return handleException(response);
  }

  Future<dynamic> putMethod({
    required String url,
    Map<String, String>? header,
    Map<String, dynamic>? body,
    String? queryParamValue,
  }) async {
    final uri = Uri.parse("$url/$queryParamValue");
    debugPrint("url ----- $uri");
    debugPrint("header ----- $header ${ApiConstants.headers}");
    final response = await http.put(
      uri,
      headers: header ?? ApiConstants.headers,
      body: json.encode(body),
    );
    debugPrint("get method resp statusCode ${response.statusCode}");
    debugPrint("get method reasonPhrase $url --> ${response.body}");
    return handleException(response);
  }

  Future<dynamic> getMethod({
    required String url,
    Map<String, String>? header,
    Map<String, dynamic>? params,
  }) async {
    final uri = Uri.parse(url).replace(queryParameters: params);
    debugPrint("url ----- $uri");
    debugPrint("header ----- $header ${ApiConstants.headers}");
    final response = await http.get(
      uri,
      headers: header ?? ApiConstants.headers,
    );
    debugPrint("get method resp statusCode ${response.statusCode}");
    debugPrint("get method reasonPhrase $url --> ${response.body}");
    return handleException(response);
  }

  Future<dynamic> postMethod({
    required String url,
    Map<String, dynamic>? body,
    Map<String, String>? header,
  }) async {
    body ??= {};
    final response = await http.post(
      Uri.parse(url),
      body: json.encode(body),
      headers: header ?? ApiConstants.headers,
    );
    return handleException(response);
  }
}
