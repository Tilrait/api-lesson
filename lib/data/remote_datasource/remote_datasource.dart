import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:repository_template/data/models/currency_model.dart';

abstract class RemoteDataSource {
  static final Dio _dio = Dio();

  static const fetCureencyCourseEndpoint = 'latest/USD';

  static Future<CurrencyModel?> fetchCurrencyCourse() async {
    try {
      final response = await _dio.get(
        "${dotenv.env['API_URL']}/${dotenv.env['CURRENCY_API_KEY']}/$fetCureencyCourseEndpoint",
      );
      return CurrencyModel.fromJson(response.data);
    } on DioException catch (e) {
      log(e.toString());
    }
    return null;
  }
}
