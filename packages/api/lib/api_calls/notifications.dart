import 'package:api/models/home/notification/notifications.dart';
import 'package:dio/dio.dart';
import 'package:api/configs/configs.dart';
import 'package:flutter/foundation.dart';

import '../exceptions/custom_exception.dart';

class NotificationCalls {
  static const String path = '/notifications';

  Future<Notifications> getAllPolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$path/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return Notifications.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }
}
