import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class RemoteDataSource {
  static final Dio _dio = Dio();

  static const fetCureencyCourseEndpoint = 'latest/USD';

  static Future<void> fetchCurrencyCourse() async {
    try{
      final response = await _dio.get("${dotenv.env['API_URL']}/${dotenv.env['CURRENCY_API_KEY']}/$fetCureencyCourseEndpoint");
      log(response.data.toString());
    } on DioException catch (e) {
      log(e.toString());
    }
  }
}
