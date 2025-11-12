import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiService {
  final Dio? _dio = Dio();

  ApiService._privateConstructor();

  static final ApiService _instance = ApiService._privateConstructor();

  factory ApiService() {
    return _instance;
  }

  static const int TIME_OUT_DURATION = 500000; // in milliseconds

  void init() {
    _dio!.options.headers['Accept'] = "application/json";
    _dio.options.headers['Content-Type'] = "application/json";
    _dio.options.connectTimeout = const Duration(
      milliseconds: TIME_OUT_DURATION,
    );
    _dio.options.receiveTimeout = const Duration(
      milliseconds: TIME_OUT_DURATION,
    );

    if (kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
        ),
      );
    }
  }

  Future<Response> get({
    required String endPoint,
    dynamic data,
    dynamic params,
    dynamic headers,
  }) async {
    try {
      var response = await _dio!.get(
        endPoint,
        data: data,
        queryParameters: params,
        options: Options(
          headers: headers,
          validateStatus: (status) {
            return status != null && status <= 502;
          },
        ),
      );

      return response;
    } catch (ex) {
      rethrow;
    }
  }
}
