import 'package:dio/dio.dart';
import 'package:flutter_application_api/src/config/app_config.dart';

class ApiService {
  final Dio dio = Dio();

  Future<Response> getData() async {
    try {
      final response = await dio.get(baseUrl2);
      return response;
    } catch (e) {
      throw Exception('Failed to load data: $e');
    }
  }
}
