import 'package:api/interceptors/token_interceptor.dart';
import 'package:dio/dio.dart';

var options = BaseOptions(
  baseUrl:
  // 'https://api.dev.2geda.net/api',
  'https://i.2geda.net/api',
  connectTimeout: const Duration(milliseconds: 30000),
  receiveTimeout: const Duration(milliseconds: 40000),
  headers: {
    'Accept': 'application/json',
  },
);

final Dio dio = Dio(options);
//..interceptors.add(TokenInterceptor(dio));
