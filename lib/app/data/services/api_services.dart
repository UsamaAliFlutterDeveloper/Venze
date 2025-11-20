import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:venuze/app/utils/constants/api_constants.dart';

enum DioMethod { post, get, put, delete }

class APIService {
  APIService._();
  static final APIService instance = APIService._();

  String get baseUrl {
    return ApiConstants.baseUrl;
  }

  late final Dio _dio =
      Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            sendTimeout: const Duration(seconds: 30),
            contentType: Headers.jsonContentType,
          ),
        )
        ..interceptors.addAll([
          if (kDebugMode) LogInterceptor(requestBody: true, responseBody: true),
        ]);

  Future<Response> request(
    String endpoint,
    DioMethod method, {
    Map<String, dynamic>? param,
    dynamic formData,
    String? contentType,
    String? token,
  }) async {
    try {
      _dio.options.headers[HttpHeaders.authorizationHeader] = token != null
          ? 'Bearer $token'
          : null;
      if (contentType != null) {
        _dio.options.contentType = contentType;
      }
      switch (method) {
        case DioMethod.post:
          return _dio.post(endpoint, data: formData ?? param);
        case DioMethod.get:
          return _dio.get(endpoint, queryParameters: param);
        case DioMethod.put:
          return _dio.put(endpoint, data: formData ?? param);
        case DioMethod.delete:
          return _dio.delete(endpoint, data: formData ?? param);
      }
    } catch (e) {
      throw Exception('Unhandled request method');
    }
  }
}
