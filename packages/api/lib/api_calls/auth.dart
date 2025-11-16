import 'dart:developer';

import 'package:api/configs/configs.dart';
import 'package:api/exceptions/custom_exception.dart';
import 'package:api/models/common/common.dart';
import 'package:api/models/login/login.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/register/register.dart';

class AuthCalls {
  static const String path = '/auth';

  /// Validates the access token. If expired, tries to refresh using refresh token.
  /// Returns a map: {"token": newToken, "refresh": newRefresh, "status": true/false}

  Future<Map<String, dynamic>> validateOrRefreshToken(
      String accessToken, String refreshToken) async {
    try {
      // Validate access token
      final response = await dio.post(
        '$path/validate-token/',
        options: Options(
          headers: {
            'authorization': 'Bearer $accessToken',
          },
        ),
      );
      if (response.statusCode == 200 && response.data['status'] == true) {
        // Token is valid
        log('AuthCalls: Access token is valid');
        return {
          'access_token': accessToken,
          'refresh_token': refreshToken,
          'status': true,
        };
      }
      // If status is not true, proceed to refresh token
    } catch (e) {
      // If error, try to refresh
      log('AuthCalls: Access token invalid, trying refresh...');
    }

    // Try to refresh token
    if (refreshToken.isEmpty) {
      log('AuthCalls: Refresh token is empty, cannot refresh');
      return {'status': false};
    }
    try {
      final refreshResponse = await dio.post(
        '$path/token/refresh/',
        data: {
          'refresh': refreshToken,
        },
        options: Options(
          contentType: 'application/json',
        ),
      );
      if (refreshResponse.statusCode == 200 &&
          refreshResponse.data['status'] == true) {
        // Return new tokens
        return {
          'access_token': refreshResponse.data['token'],
          'refresh_token': refreshResponse.data['refresh'],
          'status': true,
        };
      } else {
        return {'status': false};
      }
    } catch (e) {
      log('AuthCalls: Refresh token failed: $e');
      return {'status': false};
    }
  }

  Future<Register> register(Map<String, dynamic> data) async {
    print("TEST REGISTERATION");
    print(data.toString());
    Response response;
    try {
      response = await dio.post('$path/register/', data: data);
      debugPrint(response.data.toString());
      return Register.fromJson(response.data);
    } on DioException catch (e, trace) {
      debugPrint(e.requestOptions.connectTimeout!.inMilliseconds.toString());
      debugPrint(e.response?.data.toString());
      debugPrint(trace.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Login> login(Map<String, dynamic> data) async {
    Response response;
    try {
      print("LOGIN TEST");
      response = await dio.post(
        '$path/login/',
        data: data,
        options: Options(
          contentType: 'application/json',
        ),
      );
      print("LOGIN TEST ${response}");
      debugPrint(response.data.toString());
      return Login.fromJson(response.data);
    } on DioException catch (e) {
      print("LOGIN TEST ${e}");

      debugPrint(e.requestOptions.connectTimeout!.inMilliseconds.toString());
      debugPrint(e.response?.data.runtimeType.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Common> forgotPassword(Map<String, dynamic> data) async {
    Response response;
    try {
      response = await dio.post('$path/forgot-password/', data: data);
      debugPrint(response.data.toString());
      return Common.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.response?.data.runtimeType.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Common> changePassword(String token, Map<String, dynamic> data) async {
    Response response;
    try {
      response = await dio.post(
        '$path/change-password/',
        data: data,
        options: Options(
          headers: {
            'authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return Common.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.response?.data.runtimeType.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Common> deleteAccount(String token) async {
    Response response;
    try {
      response = await dio.delete(
        '$path/delete-account/',
        options: Options(
          headers: {
            'authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return Common.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.response?.data.runtimeType.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Common> resetPassword(Map<String, dynamic> data) async {
    Response response;
    try {
      response = await dio.post('$path/reset-password/', data: data);
      debugPrint(response.data.toString());
      return Common.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.response?.data.runtimeType.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Common> verifyAccount(Map<String, dynamic> data) async {
    Response response;
    try {
      print(data);
      response = await dio.post('$path/verify-account/', data: data);
      print(response.data.toString());
      return Common.fromJson(response.data);
    }
    on DioException catch (e) {
      print(e.response?.data.runtimeType.toString());
      throw (error(e));
    }
    catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }

  Future<Common> resendOtp(String verificationType, String token) async {
    Response response;
    try {
      response = await dio.get(
        '$path/verify-account/?verification_type=$verificationType',
        options: Options(
          headers: {
            'authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint(response.data.toString());
      return Common.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint(e.response?.data.runtimeType.toString());
      throw (error(e));
    } catch (e, trace) {
      debugPrint(e.toString());
      debugPrint(trace.toString());
      rethrow;
    }
  }
}
