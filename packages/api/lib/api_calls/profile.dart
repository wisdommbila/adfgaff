import 'dart:convert';

import 'package:api/configs/configs.dart';
import 'package:api/models/user/referral_model.dart';
import 'package:api/models/user/users.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../api.dart';

class ProfileCalls {
  static const String _path = '/account/profile';

  //profile
  Future<UserProfile> getUserProfile(String token) async {
    Response response;
    print(
      'PROFILE DETAILS CALLED: ${_path}s/retrieve/',
    );
    try {
      response = await dio.get(
        '${_path}s/retrieve/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(
          "This is the profile details response: ${response.data.toString()}");
      return UserProfile.fromJson(response.data);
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

  //Get profile for a particular user
  Future<UserProfile> getProfileForUser(String token, String profileId) async {
    Response response;
    try {
      response = await dio.get(
        '${_path}s/$profileId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      print("TESTING PROFILE");
      debugPrint(response.data.toString());
      return UserProfile.fromJson(response.data);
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

  Future<VerificationResponse> verifyProfile(
      String token, FormData data) async {
    Response response;
    try {
      response = await dio.post(
        '${_path}s/verify/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return VerificationResponse.fromJson(response.data);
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

// PUT - Initial profile creation
  Future<UserProfile> createUserProfile(String token, FormData data) async {
    Response response;
    try {
      response = await dio.put(
        '${_path}s/update/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
          contentType: 'multipart/form-data',
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return UserProfile.fromJson(response.data);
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

// PATCH - Update existing profile
  Future<UserProfile> updateUserProfile(String token, FormData data) async {
    Response response;
    try {
      response = await dio.patch(
        '${_path}s/update/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
          contentType: 'multipart/form-data',
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return UserProfile.fromJson(response.data);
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
  Future<Users> searchUsers(String token, Map<String, dynamic> data) async {
    try {
      final response = await dio.get(
        '${_path}s/search/?search=${data['search']}',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return Users.fromJson(response.data);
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

  Future<void> stickProfile(String token, int profileId) async {
    print('GET ${_path}s/$profileId/stick/');
    Response response;
    try {
      response = await dio.get(
        '${_path}s/$profileId/stick/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  Future<void> unstickProfile(String token, int profileId) async {
    Response response;
    try {
      response = await dio.get(
        '${_path}s/$profileId/unstick/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  Future<Users> getSticking(String token, String userId) async {
    Response response;
    try {
      final response = await dio.get(
        '${_path}s/$userId/sticking/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return Users.fromJson(response.data);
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

  Future<Users> getStickers(String token, String userId) async {
    Response response;
    try {
      final response = await dio.get(
        '${_path}s/$userId/stickers/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      return Users.fromJson(response.data);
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

  // Media
  Future<UserProfileMediaListResponse> getUserFiles(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/files/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaListResponse.fromJson(response.data);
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

  Future<UserProfileMediaResponse> readUserFile(
      String token, int fileId) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/files/$fileId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaResponse.fromJson(response.data);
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

  Future<void> deleteUserFile(String token, int fileId) async {
    Response response;
    try {
      response = await dio.delete(
        '$_path/media/files/$fileId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  // Images
  Future<UserProfileMediaListResponse> getUserImages(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/images/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaListResponse.fromJson(response.data);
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

  Future<UserProfileMediaResponse> readUserImage(
      String token, int imageId) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/images/$imageId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaResponse.fromJson(response.data);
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

  Future<void> deleteUserImage(String token, int imageId) async {
    Response response;
    try {
      response = await dio.delete(
        '$_path/media/images/$imageId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  // Videos
  Future<UserProfileMediaListResponse> getUserVideos(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/videos/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaListResponse.fromJson(response.data);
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

  Future<UserProfileMediaResponse> readUserVideo(
      String token, int videoId) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/videos/$videoId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaResponse.fromJson(response.data);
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

  Future<void> deleteUserVideo(String token, int videoId) async {
    Response response;
    try {
      response = await dio.delete(
        '$_path/media/videos/$videoId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  // Voice Notes
  Future<UserProfileMediaListResponse> getUserVoiceNotes(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/voice-notes/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaListResponse.fromJson(response.data);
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

  Future<UserProfileMediaResponse> readUserVoiceNote(
      String token, int voiceNoteId) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/media/voice-notes/$voiceNoteId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserProfileMediaResponse.fromJson(response.data);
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

  Future<void> deleteUserVoiceNote(String token, int voiceNoteId) async {
    Response response;
    try {
      response = await dio.delete(
        '$_path/media/voice-notes/$voiceNoteId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  // Create Media
  Future<UserProfileMediaResponse> createUserMedia(
      String token, Map<String, dynamic> data) async {
    Response response;
    try {
      response = await dio.post(
        '$_path/medias/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      debugPrint(response.data.toString());
      return UserProfileMediaResponse.fromJson(response.data);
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

  Future<void> deleteUserMedia(String token, int mediaId) async {
    Response response;
    try {
      response = await dio.delete(
        '$_path/medias/$mediaId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  // Phone
  Future<UserPhoneListResponse> getUserPhones(String token) async {
    debugPrint(token);
    Response response;
    try {
      response = await dio.get(
        '$_path/phones/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserPhoneListResponse.fromJson(response.data);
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

  Future<UserPhoneResponse> addUserPhone(
      String token, Map<String, dynamic> data) async {
    debugPrint(data.toString());
    Response response;
    try {
      response = await dio.post(
        '$_path/phones/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: FormData.fromMap(data),
      );
      debugPrint(response.data.toString());
      return UserPhoneResponse.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint('Status code: ${e.response?.statusCode.toString()}');
      debugPrint(e.response?.data.runtimeType.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<UserPhoneResponse> readUserPhone(String token, int phoneId) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/phones/$phoneId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserPhoneResponse.fromJson(response.data);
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

  Future<UserPhoneResponse> updateUserPhone(
      String token, int phoneId, Map<String, dynamic> data) async {
    Response response;
    try {
      response = await dio.put(
        '$_path/phones/$phoneId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: FormData.fromMap(data),
      );
      debugPrint(response.data.toString());
      return UserPhoneResponse.fromJson(response.data);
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

  Future<void> deleteUserPhone(String token, int phoneId) async {
    Response response;
    try {
      response = await dio.delete(
        '$_path/phones/$phoneId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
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

  // Rewards
  Future<UserRewardListResponse> getUserRewards(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/rewards/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserRewardListResponse.fromJson(response.data);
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

  Future<UserRewardResponse> readUserReward(String token, int rewardId) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/rewards/$rewardId/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return UserRewardResponse.fromJson(response.data);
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

  Future<Map<String, dynamic>> claimReward(
      String token, Map<String, dynamic> data) async {
    Response response;
    try {
      response = await dio.post(
        '$_path/rewards/claim-reward/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
        data: data,
      );
      return response.data;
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

  // Songs
  Future<SongListResponse> getDownloadedSongs(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/songs/downloads/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return SongListResponse.fromJson(response.data);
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

  Future<SongListResponse> getRecentlyPlayedSongs(String token) async {
    Response response;
    try {
      response = await dio.get(
        '$_path/songs/recently-played/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return SongListResponse.fromJson(response.data);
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

  Future<void> addToFavorites(String token, int profileId) async {}

  Future<void> removeFromFavorites(String token, int profileId) async {}

  Future<Referral?> getReferral(String token) async {
    try {
      final response = await dio.get(
        '/auth/referral-generator/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint('Code Generated: ${response.data[0]}');
      debugPrint('Code Generated: ${response.statusCode}');

      if (response.statusCode == 200) {
        // final Map<String, dynamic> body = ;
        // print("TESTINGGG ${body}");
        // // some APIs wrap inside `data`
        // final data = body['data'] ?? body;

        return Referral.fromJson((response.data[0]));
      } else {
        print('❌ Error: ${response.statusCode} - ${response.data}');
        return null;
      }
    } catch (e) {
      print('⚠️ Exception in getReferral: $e');
      return null;
    }
  }

  Future<String> generateReferralCode(String token) async {
    Response response;
    try {
      response = await dio.post(
        '/auth/referral-generator/',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint('Code Generated: ${response.data}');

      if (response.data is List) {
        throw Exception(
            'Invalid response format - received array instead of object');
      }

      final code = response.data['referral_code']?.toString();
      if (code == null || code.isEmpty) {
        throw Exception('No valid referral code found in response');
      }
      return code;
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
