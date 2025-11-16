import 'package:api/models/home/status/user_story.dart';
import 'package:dio/dio.dart';
import 'package:api/configs/configs.dart';
import 'package:flutter/foundation.dart';
import 'package:api/api.dart';

class StatusApi {
  static const String path = '/feeds/user/status/';

  Future<StatusResponse> getUsersStatus(String token) async {
    try {
      final response = await dio.get(
        path,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint("Status Response data: ${response.data}");
      return StatusResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint("Status DioException Error: ${e.response?.data}");
      debugPrint("status trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("Status catch: $e");
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<StatusResponse> fetchStatuses(String token) async {
    try {
      final response = await dio.get(
        path,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint("Status Response data: ${response.data}");
      return StatusResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint("Status DioException Error: ${e.response?.data}");
      debugPrint("status trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint("Status catch: $e");
      debugPrint(trace.toString());
      rethrow;
    }
  }

  List<UserStory> groupStatusesByUser(List<Status> statuses) {
    final Map<int, List<Status>> grouped = {};

    for (final status in statuses) {
      final userId = status.user?.id;
      if (userId == null) continue;

      grouped.putIfAbsent(userId, () => []);
      grouped[userId]!.add(status);
    }

    return grouped.entries.map((entry) {
      final firstStatus = entry.value.first;
      return UserStory(
        userId: entry.key,
        username: firstStatus.user?.username ?? 'Unknown',
        profilePicture: firstStatus.user?.profile?.profilePicture,
        statuses: entry.value,
      );
    }).toList();
  }

  Future<UserStatusModel> viewStatus(String token) async {
    try {
      final response = await dio.get(
        path,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return UserStatusModel.fromJson(response.data);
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

  Future<StatusResponse> createStatus(String token, FormData data) async {
    try {
      final response = await dio.post(
        path,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return StatusResponse.fromJson(response.data);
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

  Future<StatusResponse> deleteStatus(String token, String statusId) async {
    try {
      final response = await dio.delete(
        '$path$statusId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return StatusResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint("DioException deleteStatus: ${e.response?.data}");
      debugPrint("deleteStatus Trace: $trace");
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }
}
