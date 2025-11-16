// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
// import 'package:api/api_calls/auth.dart';
// import 'package:2geda/screens/auth/token_manager.dart';

// class TokenInterceptor extends Interceptor {
//   final Dio dio;
//   bool _isRefreshing = false;

//   final TokenManager tokenManager = TokenManager();

//   TokenInterceptor(this.dio);

//   @override
//   Future<void> onRequest(
//       RequestOptions options, RequestInterceptorHandler handler) async {
//     final token =
//         await tokenManager.getToken(); // SharedPreferences or secure storage

//     if (token != null && token.isNotEmpty) {
//       options.headers['Authorization'] = 'Bearer $token';
//     }

//     return handler.next(options);
//   }

//   @override
//   Future<void> onError(
//       DioException err, ErrorInterceptorHandler handler) async {
//     final path = err.requestOptions.path;

//     if (path.contains('/auth/login/') ||
//         path.contains('/auth/register/') ||
//         path.contains('/auth/token/refresh/') ||
//         path.contains('/auth/validate-token/')) {
//       return handler.next(err); // Don't retry these
//     }
//     // Only act on 401 errors
//     if (err.response?.statusCode == 401 || err.response?.statusCode == 403) {
//       final accessToken = await tokenManager.getToken();
//       final refreshToken = await tokenManager.getRefreshToken();

//       if (accessToken != null && refreshToken != null) {
//         debugPrint('Attempting token refresh...');
//         final AuthCalls authCalls = AuthCalls();
//         final Map<String, dynamic> result =
//             await authCalls.validateOrRefreshToken(
//           accessToken,
//           refreshToken,
//         );
//         _isRefreshing = false;

//         if (!_isRefreshing) {
//           _isRefreshing = true;
//           try {
//             if (result['status'] == true) {
//               final newToken = result['access_token'];
//               //final newRefresh = result['refresh_token'];

//               // Save updated tokens
//               if (result['access_token'] != null) {
//                 await tokenManager.saveToken(result['access_token']);
//               }
//               if (result['refresh_token'] != null) {
//                 await tokenManager.saveRefreshToken(result['refresh_token']);
//               }

//               // Clone and retry the failed request
//               final clonedRequest =
//                   await _retryRequest(err.requestOptions, newToken);
//               return handler.resolve(clonedRequest);
//             } else {
//               debugPrint('Token refresh failed. Redirecting to login...');
//               await tokenManager.deleteAllTokens();
//               // Optional: navigate to login screen
//             }
//           } on Exception catch (e) {
//             debugPrint('Token refresh error: $e');
//             // If refresh fails, delete tokens and redirect to login
//             _isRefreshing = false;
//             rethrow;
//           }
//         }
//       }
//     }

//     // If not handled, forward the error
//     return handler.next(err);
//   }

//   Future<Response> _retryRequest(
//       RequestOptions requestOptions, String newAccessToken) async {
//     final newOptions = Options(
//       method: requestOptions.method,
//       headers: {
//         ...requestOptions.headers,
//         'Authorization': 'Bearer $newAccessToken',
//       },
//       contentType: requestOptions.contentType,
//       responseType: requestOptions.responseType,
//       extra: requestOptions.extra,
//       followRedirects: requestOptions.followRedirects,
//       receiveDataWhenStatusError: requestOptions.receiveDataWhenStatusError,
//     );

//     return dio.request(
//       requestOptions.path,
//       data: requestOptions.data,
//       queryParameters: requestOptions.queryParameters,
//       options: newOptions,
//     );
//   }
// }
