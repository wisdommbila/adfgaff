import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../configs/configs.dart';
import '../exceptions/custom_exception.dart';
import '../models/connect/connect_business.dart';
import '../models/connect/connect_businesses.dart';
import '../models/connect/connect_users.dart';
import '../models/user/user_profile.dart';

class ConnectApi {
  Future<ConnectBusinesses> getNearbyBusinesses(String token) async {
    try {
      final response = await dio.get(
        '/business/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final ConnectBusinesses businesses =
          ConnectBusinesses.fromJson(response.data);
      return businesses;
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

  Future<ConnectBusiness> getNearbyBusinessRead(
      int businessId, String token) async {
    try {
      final response = await dio.get(
        '/connect/nearby-business/$businessId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final ConnectBusiness business = ConnectBusiness.fromJson(response.data);
      return business;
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
int distance = 0;
  Future<ConnectUsers> getNearbyUsers(String token) async {
    try {
      final response = await dio.get(
        '/connect/nearby-users/?page=1&page_size=1000&distance=${distance}',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      print("getNearbyUsers response ${response.data}");
      final ConnectUsers users = ConnectUsers.fromJson(response.data);
      return users;
    } on DioException catch (e, trace) {
      debugPrint("getNearbyUsers Dio Excep: ${e.response?.data.runtimeType}");
      debugPrint("getNearbyUsers trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("getNearbyUsers catch e: $e");
      debugPrint("getNearbyUsers catch trace $trace");
      rethrow;
    }
  }

  Future<UserProfile> getNearbyUserRead(int userId, String token) async {
    try {
      final response = await dio.get(
        '/connect/nearby-user/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final UserProfile userProfile = UserProfile.fromJson(response.data);
      return userProfile;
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
