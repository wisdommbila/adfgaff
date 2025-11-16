import 'package:api/configs/configs.dart';
import 'package:api/models/polls/poll_response.dart';
import 'package:dio/dio.dart';
import 'package:api/exceptions/custom_exception.dart';
import 'package:flutter/foundation.dart';

import '../models/polls/polls_list.dart';

class PollsCalls {
  static const String path = '/polls/user';
  static const String mainPath = '/polls';

  //Get All
  Future<PollsList> getAllPolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$mainPath/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  //Get User polls
  Future<PollsList> getAllUserPolls(String token) async {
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
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  //Find polls
  Future<PollsList> findPolls(String token, String description) async {
    Response response;
    try {
      response = await dio.get(
        '$mainPath/find/?$description',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  //Find user polls
  Future<PollsList> findUserPolls(String token, String description) async {
    Response response;
    try {
      response = await dio.get(
        '$path/find/?$description',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  //User Promoted polls
  Future<PollsList> getUserPromotedPolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$path/promoted/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  //Paid polls
  Future<PollsList> getPaidPolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$mainPath/paid/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  //Promoted polls
  Future<PollsList> getPromotedPolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$mainPath/promoted/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  //Suggested polls
  Future<PollsList> getSuggestedPolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$mainPath/suggested/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  Future<PollsList> getActivePolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$path/active/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  Future<PollsList> getEndedPolls(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$path/ended/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollsList.fromJson(response.data);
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

  Future<PollResponse> createPoll(
      String token, Map<String, dynamic> data) async {
    debugPrint(data.toString());
    Response response;
    try {
      response = await dio.post(
        '$path/',
        data: data['pollData'],
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      await dio.patch(
        '/polls/media-upload/${response.data['data']['id']}/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: FormData.fromMap(
          {
            'media_file': data['files'],
            'poll_id': response.data['data']['id'],
          },
        ),
      );
      return PollResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint('Response Error Data: $e');
      debugPrint(e.response?.data.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<PollResponse> updatePoll(
      String token, Map<String, dynamic> data, String pollId) async {
    debugPrint(data.toString());
    Response response;
    try {
      response = await dio.put(
        '$path/$pollId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return PollResponse.fromJson(response.data);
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

  Future<PollResponse> deletePoll(String token, String pollId) async {
    Response response;
    try {
      response = await dio.delete(
        '$path/$pollId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollResponse.fromJson(response.data);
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

  Future<PollResponse> getPollUserRead(String token, String pollId) async {
    Response response;
    try {
      response = await dio.get(
        '$path/$pollId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollResponse.fromJson(response.data);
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

  Future<PollResponse> getPollsRead(String token, String pollId) async {
    Response response;
    try {
      response = await dio.get(
        '$mainPath/$pollId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollResponse.fromJson(response.data);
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

  //Vote poll
  Future<PollResponse> votePoll(
      String token, Map<String, dynamic> data, String pollId) async {
    debugPrint(data.toString());
    Response response;
    try {
      response = await dio.post(
        '$mainPath/$pollId/vote/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return PollResponse.fromJson(response.data);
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

  //Promote poll
  Future<PollResponse> promotePoll(
      String token, Map<String, dynamic> data, String pollId) async {
    debugPrint(data.toString());
    Response response;
    try {
      response = await dio.post(
        '$mainPath/$pollId/promote-poll/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return PollResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint(e.response?.data.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<PollResponse> closePoll(String token, String pollId) async {
    Response response;
    try {
      response = await dio.get(
        '$path/$pollId/close/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return PollResponse.fromJson(response.data);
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
